import 'package:drift/drift.dart';

import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';

part 'sources_dao.g.dart';

/// Sources (Cash, Bank, Wallet, Credit) and their derived balances.
@DriftAccessor(tables: <Type>[Sources, Transactions])
class SourcesDao extends DatabaseAccessor<AppDatabase> with _$SourcesDaoMixin {
  SourcesDao(super.attachedDatabase);

  static const int maxNameLength = 40;

  /// Active sources with balances, oldest first.
  Future<List<SourceWithBalance>> getActive() => _activeQuery().get();

  /// Sum of all active source balances.
  Future<int> getTotalBalance() async {
    final List<SourceWithBalance> list = await getActive();
    return list.fold<int>(0, (int sum, SourceWithBalance s) => sum + s.balance);
  }

  /// One source (archived too) with its balance, or null if missing.
  Future<SourceWithBalance?> getById(int id) =>
      _activeQuery(id: id, includeArchived: true).getSingleOrNull();

  Selectable<SourceWithBalance> _activeQuery({
    int? id,
    bool includeArchived = false,
  }) {
    final List<String> where = <String>[
      if (!includeArchived) 's.archived = 0',
      if (id != null) 's.id = ?2',
    ];
    return customSelect(
      'SELECT s.*, ${AppDatabase.balanceSql} AS balance, '
      '(SELECT MAX(u.occurred_at) FROM transactions u '
      'WHERE u.source_id = s.id OR u.to_source_id = s.id) AS last_used_at '
      'FROM sources s'
      '${where.isEmpty ? '' : ' WHERE ${where.join(' AND ')}'}'
      ' ORDER BY s.created_at, s.id',
      variables: <Variable<Object>>[
        const Variable<int>(null),
        if (id != null) Variable<int>(id),
      ],
      readsFrom: <ResultSetImplementation<dynamic, dynamic>>{
        sources,
        transactions,
      },
    ).asyncMap(
      (QueryRow row) async => SourceWithBalance(
        source: await sources.mapFromRow(row),
        balance: row.read<int>('balance'),
        lastUsedAt: row.readNullable<DateTime>('last_used_at'),
      ),
    );
  }

  /// Adds a source. Only credit sources may open below zero.
  ///
  /// Throws [InvalidNameException], [DuplicateNameException] or
  /// [InvalidAmountException].
  Future<int> add({
    required String name,
    required SourceType type,
    int openingBalance = 0,
  }) => transaction(() async {
    final String clean = await _checkName(name);
    if (openingBalance < 0 && type != SourceType.credit) {
      throw InvalidAmountException(openingBalance);
    }
    return into(sources).insert(
      SourcesCompanion.insert(
        name: clean,
        type: type,
        openingBalance: Value<int>(openingBalance),
      ),
    );
  });

  /// Edits a source. Fields left null keep their value.
  ///
  /// Throws [NotFoundException], [InactiveSourceException],
  /// [InvalidNameException], [DuplicateNameException], or
  /// [InsufficientBalanceException] when the change would leave a
  /// non-credit source below zero.
  Future<void> edit(
    int id, {
    String? name,
    SourceType? type,
    int? openingBalance,
  }) => transaction(() async {
    final SourceEntry current = await _get(id);
    if (current.archived) throw InactiveSourceException(id);
    final String? clean = name == null
        ? null
        : await _checkName(name, exceptId: id);
    await (update(sources)..where(($SourcesTable s) => s.id.equals(id))).write(
      SourcesCompanion(
        name: Value<String>.absentIfNull(clean),
        type: Value<SourceType>.absentIfNull(type),
        openingBalance: Value<int>.absentIfNull(openingBalance),
      ),
    );
    await attachedDatabase.ensureNotOverdrawn(<int>[id]);
  });

  /// Removes a source from use. Past transactions keep pointing at it.
  ///
  /// Throws [SourceHasBalanceException] unless the balance is zero, and
  /// [LastSourceException] if it is the only active source.
  Future<void> archive(int id) => transaction(() async {
    final SourceEntry current = await _get(id);
    if (current.archived) return;
    final int balance = await attachedDatabase.balanceOf(id);
    if (balance != 0) {
      throw SourceHasBalanceException(
        sourceName: current.name,
        balance: balance,
      );
    }
    final int active =
        await (selectOnly(sources)
              ..addColumns(<Expression<Object>>[sources.id.count()])
              ..where(sources.archived.equals(false)))
            .map((TypedResult r) => r.read(sources.id.count()) ?? 0)
            .getSingle();
    if (active <= 1) throw const LastSourceException();
    await (update(sources)..where(($SourcesTable s) => s.id.equals(id))).write(
      const SourcesCompanion(archived: Value<bool>(true)),
    );
  });

  Future<SourceEntry> _get(int id) async {
    final SourceEntry? row = await (select(
      sources,
    )..where(($SourcesTable s) => s.id.equals(id))).getSingleOrNull();
    if (row == null) throw NotFoundException('Source', id);
    return row;
  }

  /// Trims [name] and checks it is valid and unused by another active
  /// source (case-insensitive).
  Future<String> _checkName(String name, {int? exceptId}) async {
    final String clean = name.trim();
    if (clean.isEmpty || clean.length > maxNameLength) {
      throw InvalidNameException(name);
    }
    final SourceEntry? clash =
        await (select(sources)
              ..where(
                ($SourcesTable s) =>
                    s.name.equals(clean) &
                    s.archived.equals(false) &
                    (exceptId == null
                        ? const Constant<bool>(true)
                        : s.id.equals(exceptId).not()),
              )
              ..limit(1))
            .getSingleOrNull();
    if (clash != null) throw DuplicateNameException(clean);
    return clean;
  }
}
