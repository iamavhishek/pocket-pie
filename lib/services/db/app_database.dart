import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'package:expense_manager_final/services/db/categories_dao.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/settings_dao.dart';
import 'package:expense_manager_final/services/db/sources_dao.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/services/db/transactions_dao.dart';

part 'app_database.g.dart';

/// Local SQLite database. All amounts are minor units (cents).
///
/// Pass a [QueryExecutor] in tests, e.g. `NativeDatabase.memory()`.
@DriftDatabase(
  tables: <Type>[Sources, Categories, Transactions, AppSettings],
  daos: <Type>[SourcesDao, CategoriesDao, TransactionsDao, SettingsDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(
        executor ??
            driftDatabase(
              name: 'expense_manager',
              // Not Documents: that folder is visible in the Files app,
              // where only backups belong.
              native: const DriftNativeOptions(databasePath: _databasePath),
            ),
      );

  static const String _fileName = 'expense_manager.sqlite';

  /// The database lives in application support (hidden from the Files
  /// app). Versions before 1.0.1 kept it in Documents: move it over once.
  static Future<String> _databasePath() async {
    final Directory support = await getApplicationSupportDirectory();
    await support.create(recursive: true);
    final String path = '${support.path}/$_fileName';
    await moveLegacyDatabase(
      from: (await getApplicationDocumentsDirectory()).path,
      to: support.path,
    );
    return path;
  }

  /// Moves the database (and its -wal/-shm files) from folder [from] to
  /// [to], unless [to] already has one. Safe to call every launch.
  static Future<void> moveLegacyDatabase({
    required String from,
    required String to,
  }) async {
    final File old = File('$from/$_fileName');
    if (!old.existsSync() || File('$to/$_fileName').existsSync()) return;
    for (final String suffix in <String>['-wal', '-shm', '']) {
      final File f = File('$from/$_fileName$suffix');
      if (f.existsSync()) {
        try {
          await f.rename('$to/$_fileName$suffix');
        } on FileSystemException {
          // Different volume: copy, then delete.
          await f.copy('$to/$_fileName$suffix');
          await f.delete();
        }
      }
    }
  }

  /// Creates the database, opens it (runs migrations and enables foreign
  /// keys) and returns it ready to use. Pass [executor] in tests, e.g.
  /// `NativeDatabase.memory()`.
  static Future<AppDatabase> makeInstance([QueryExecutor? executor]) async {
    final AppDatabase db = AppDatabase(executor);
    try {
      // Drift opens lazily; the first query opens it now so errors surface here.
      await db.customSelect('SELECT 1').get();
    } catch (_) {
      await db.close();
      rethrow;
    }
    return db;
  }

  @override
  int get schemaVersion => 3;

  /// Oldest schema a backup file may have to be restored.
  static const int minRestorableVersion = 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      await into(appSettings).insert(const AppSettingsCompanion());
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.addColumn(appSettings, appSettings.biometricUnlock);
        await m.addColumn(appSettings, appSettings.autoBackup);
        await m.addColumn(appSettings, appSettings.lastBackupAt);
      }
      if (from < 3) {
        await m.addColumn(appSettings, appSettings.profileName);
        await m.addColumn(appSettings, appSettings.profileEmail);
      }
    },
    beforeOpen: (OpeningDetails details) async {
      // SQLite ignores foreign keys unless enabled per connection.
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  /// SQL for a source's balance: opening balance, plus income, minus
  /// expenses and outgoing transfers, plus incoming transfers. Expects the
  /// source aliased as `s` and one variable: a transaction id to leave out
  /// (or null).
  static const String balanceSql = '''
s.opening_balance
  + COALESCE((SELECT SUM(CASE WHEN t.type = 'income' THEN t.amount ELSE -t.amount END)
      FROM transactions t WHERE t.source_id = s.id AND t.id IS NOT ?1), 0)
  + COALESCE((SELECT SUM(t.amount)
      FROM transactions t WHERE t.to_source_id = s.id AND t.id IS NOT ?1), 0)''';

  /// Current balance of [sourceId]. With [ignoreTransactionId], that
  /// transaction is left out (used to check edits and deletes).
  Future<int> balanceOf(int sourceId, {int? ignoreTransactionId}) async {
    final QueryRow? row = await customSelect(
      'SELECT $balanceSql AS balance FROM sources s WHERE s.id = ?2',
      variables: <Variable<Object>>[
        Variable<int>(ignoreTransactionId),
        Variable<int>(sourceId),
      ],
      readsFrom: <ResultSetImplementation<dynamic, dynamic>>{
        sources,
        transactions,
      },
    ).getSingleOrNull();
    if (row == null) throw NotFoundException('Source', sourceId);
    return row.read<int>('balance');
  }

  /// Throws [InsufficientBalanceException] if any non-credit source in
  /// [sourceIds] is below zero. Call inside a transaction after writing,
  /// so the write is rolled back.
  Future<void> ensureNotOverdrawn(
    Iterable<int> sourceIds, {
    int? changedTransactionId,
  }) async {
    for (final int id in sourceIds.toSet()) {
      final SourceEntry source = await (select(
        sources,
      )..where(($SourcesTable s) => s.id.equals(id))).getSingle();
      if (source.type == SourceType.credit) continue;
      final int balance = await balanceOf(id);
      if (balance < 0) {
        throw InsufficientBalanceException(
          sourceName: source.name,
          available: changedTransactionId == null
              ? balance
              : await balanceOf(id, ignoreTransactionId: changedTransactionId),
        );
      }
    }
  }

  /// Deletes every transaction, category and source, and resets settings.
  /// Onboarding shows again afterwards.
  Future<void> eraseAll() => transaction(() async {
    await delete(transactions).go();
    await delete(categories).go();
    await delete(sources).go();
    await delete(appSettings).go();
    await into(appSettings).insert(const AppSettingsCompanion());
  });

  /// Transactions copied per step of [backupTo].
  static const int backupBatch = 100;

  /// Writes a copy of the whole database to [path] (a new file), settings
  /// included. Transactions are copied in batches; [onProgress] gets
  /// (copied, total) after each. A failure deletes the partial file.
  Future<void> backupTo(
    String path, {
    void Function(int done, int total)? onProgress,
  }) async {
    await customStatement('ATTACH DATABASE ? AS out', <Object>[path]);
    try {
      final List<QueryRow> schema = await customSelect(
        "SELECT sql FROM sqlite_master WHERE sql IS NOT NULL AND name NOT "
        "LIKE 'sqlite_%' ORDER BY type = 'index'",
      ).get();
      await transaction(() async {
        for (final QueryRow r in schema) {
          // Same DDL, created in the attached file.
          await customStatement(
            r
                .read<String>('sql')
                .replaceFirstMapped(
                  RegExp(r'^CREATE (UNIQUE )?(TABLE|INDEX) (IF NOT EXISTS )?'),
                  (Match m) => '${m[0]}out.',
                ),
          );
        }
        for (final String t in <String>[
          'sources',
          'categories',
          'app_settings',
        ]) {
          await customStatement('INSERT INTO out.$t SELECT * FROM $t');
        }
        final int total = await countTransactions();
        onProgress?.call(0, total);
        for (int done = 0; done < total; done += backupBatch) {
          await customStatement(
            'INSERT INTO out.transactions SELECT * FROM transactions '
            'ORDER BY id LIMIT ? OFFSET ?',
            <Object>[backupBatch, done],
          );
          onProgress?.call(
            done + backupBatch > total ? total : done + backupBatch,
            total,
          );
        }
        await customStatement('PRAGMA out.user_version = $schemaVersion');
      });
    } catch (_) {
      await customStatement('DETACH DATABASE out');
      final File partial = File(path);
      if (partial.existsSync()) await partial.delete();
      rethrow;
    }
    await customStatement('DETACH DATABASE out');
  }

  /// Replaces all data with the backup at [path]. Checks the file first;
  /// throws [InvalidBackupException] when it isn't a backup of this app.
  /// All or nothing: a failure leaves the current data untouched.
  Future<void> restoreFrom(String path) async {
    try {
      await customStatement('ATTACH DATABASE ? AS backup', <Object>[path]);
    } on Object {
      throw const InvalidBackupException();
    }
    try {
      final int version = await _backupVersion();
      if (version < minRestorableVersion || version > schemaVersion) {
        throw const InvalidBackupException();
      }
      // Settings columns added after v1 may be missing in older backups.
      final Set<String> settingsColumns = <String>{
        for (final QueryRow r in await customSelect(
          'PRAGMA backup.table_info(app_settings)',
        ).get())
          r.read<String>('name'),
      };
      final String shared = <String>[
        for (final GeneratedColumn<Object> c in appSettings.$columns)
          if (settingsColumns.contains(c.name)) c.name,
      ].join(', ');
      await customStatement('PRAGMA foreign_keys = OFF');
      try {
        await transaction(() async {
          await customStatement('DELETE FROM transactions');
          await customStatement('DELETE FROM categories');
          await customStatement('DELETE FROM sources');
          await customStatement('DELETE FROM app_settings');
          await customStatement(
            'INSERT INTO sources SELECT * FROM backup.sources',
          );
          await customStatement(
            'INSERT INTO categories SELECT * FROM backup.categories',
          );
          await customStatement(
            'INSERT INTO transactions SELECT * FROM backup.transactions',
          );
          await customStatement(
            'INSERT INTO app_settings ($shared) '
            'SELECT $shared FROM backup.app_settings',
          );
        });
      } finally {
        await customStatement('PRAGMA foreign_keys = ON');
      }
      // Tell queries that read these tables to refresh.
      notifyUpdates(<TableUpdate>{
        for (final TableInfo<Table, Object?> t in allTables)
          TableUpdate.onTable(t),
      });
    } on InvalidBackupException {
      rethrow;
    } on Object catch (e) {
      if (e is DbException) rethrow;
      throw const InvalidBackupException();
    } finally {
      await customStatement('DETACH DATABASE backup');
    }
  }

  /// Schema version of the attached backup; 0 when it has no app tables.
  Future<int> _backupVersion() async {
    final List<QueryRow> tables = await customSelect(
      "SELECT name FROM backup.sqlite_master WHERE type = 'table' AND name "
      "IN ('sources', 'categories', 'transactions', 'app_settings')",
    ).get();
    if (tables.length != 4) return 0;
    final QueryRow row = await customSelect('PRAGMA backup.user_version')
        .getSingle();
    return row.data.values.first as int;
  }

  /// Number of transactions (backup screen, export sheet).
  Future<int> countTransactions() async {
    final Expression<int> count = transactions.id.count();
    final TypedResult r = await (selectOnly(
      transactions,
    )..addColumns(<Expression<Object>>[count])).getSingle();
    return r.read(count) ?? 0;
  }
}
