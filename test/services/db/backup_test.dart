import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';

void main() {
  late Directory dir;
  late AppDatabase db;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('backup_test');
    db = await AppDatabase.makeInstance(NativeDatabase.memory());
  });
  tearDown(() async {
    await db.close();
    await dir.delete(recursive: true);
  });

  Future<void> seed(AppDatabase d) async {
    final int cash = await d.sourcesDao.add(
      name: 'Cash',
      type: SourceType.cash,
      openingBalance: 5000,
    );
    final int food = await d.categoriesDao.add(
      name: 'Food',
      kind: CategoryKind.expense,
      icon: 'food',
    );
    await d.transactionsDao.add(
      TransactionDraft(
        type: TransactionType.expense,
        amount: 1240,
        sourceId: cash,
        categoryId: food,
        occurredAt: DateTime(2026, 12, 23),
      ),
    );
    await d.settingsDao.setCurrency(code: 'EUR', symbol: '€');
  }

  test('back up, change data, restore brings the backup back', () async {
    await seed(db);
    final String path = '${dir.path}/a.sqlite';
    await db.backupTo(path);

    await db.eraseAll();
    expect(await db.countTransactions(), 0);

    await db.restoreFrom(path);
    expect(await db.countTransactions(), 1);
    expect((await db.sourcesDao.getActive()).single.balance, 3760);
    expect((await db.settingsDao.get()).currencyCode, 'EUR');
  });

  test('a file that is not a backup is rejected, data kept', () async {
    await seed(db);
    final File junk = File('${dir.path}/junk.sqlite')
      ..writeAsStringSync('not a database');
    await expectLater(
      db.restoreFrom(junk.path),
      throwsA(isA<InvalidBackupException>()),
    );
    final AppDatabase other = AppDatabase(
      NativeDatabase(File('${dir.path}/other.sqlite')),
    );
    // Opening creates the app tables; drop them to get a foreign file.
    await other.customStatement('PRAGMA foreign_keys = OFF');
    for (final String t in <String>[
      'transactions',
      'categories',
      'sources',
      'app_settings',
    ]) {
      await other.customStatement('DROP TABLE $t');
    }
    await other.customStatement('CREATE TABLE x (a INTEGER)');
    await other.close();
    await expectLater(
      db.restoreFrom('${dir.path}/other.sqlite'),
      throwsA(isA<InvalidBackupException>()),
    );
    expect(await db.countTransactions(), 1);
  });

  test('a v1 backup (no new settings columns) restores', () async {
    await seed(db);
    final String path = '${dir.path}/v1.sqlite';
    await db.backupTo(path);
    // Turn the copy into a v1 file: drop the newer columns.
    final AppDatabase old = AppDatabase(NativeDatabase(File(path)));
    await old.customSelect('SELECT 1').get();
    for (final String c in <String>[
      'biometric_unlock',
      'auto_backup',
      'last_backup_at',
      'profile_name',
      'profile_email',
    ]) {
      await old.customStatement('ALTER TABLE app_settings DROP COLUMN $c');
    }
    await old.customStatement('PRAGMA user_version = 1');
    await old.executor.close();

    await db.eraseAll();
    await db.restoreFrom(path);
    final SettingsEntry s = await db.settingsDao.get();
    expect(s.currencyCode, 'EUR');
    expect(s.autoBackup, isFalse);
    expect(await db.countTransactions(), 1);
  });

  test('migration from v1 adds the new settings columns', () async {
    final File file = File('${dir.path}/upgrade.sqlite');
    final AppDatabase v2 = AppDatabase(NativeDatabase(file));
    await v2.settingsDao.setCurrency(code: 'GBP', symbol: '£');
    for (final String c in <String>[
      'biometric_unlock',
      'auto_backup',
      'last_backup_at',
      'profile_name',
      'profile_email',
    ]) {
      await v2.customStatement('ALTER TABLE app_settings DROP COLUMN $c');
    }
    await v2.customStatement('PRAGMA user_version = 1');
    await v2.close();

    final AppDatabase reopened = AppDatabase(NativeDatabase(file));
    final SettingsEntry s = await reopened.settingsDao.get();
    expect(s.currencyCode, 'GBP');
    expect(s.biometricUnlock, isFalse);
    expect(s.lastBackupAt, isNull);
    await reopened.settingsDao.setLastBackupAt(DateTime(2026, 12, 20));
    expect(
      (await reopened.settingsDao.get()).lastBackupAt,
      DateTime(2026, 12, 20),
    );
    await reopened.close();
  });

  test('migration from v2 adds the profile and keeps the data', () async {
    final File file = File('${dir.path}/upgrade2.sqlite');
    final AppDatabase v3 = AppDatabase(NativeDatabase(file));
    await seed(v3);
    for (final String c in <String>['profile_name', 'profile_email']) {
      await v3.customStatement('ALTER TABLE app_settings DROP COLUMN $c');
    }
    await v3.customStatement('PRAGMA user_version = 2');
    await v3.close();

    final AppDatabase reopened = AppDatabase(NativeDatabase(file));
    expect((await reopened.settingsDao.get()).profileName, isNull);
    expect((await reopened.settingsDao.get()).currencyCode, 'EUR');
    expect(await reopened.countTransactions(), 1);
    await reopened.settingsDao.setProfile(name: ' Ada ', email: '');
    expect((await reopened.settingsDao.get()).profileName, 'Ada');
    expect((await reopened.settingsDao.get()).profileEmail, isNull);
    await reopened.close();
  });

  test('backup keeps the profile', () async {
    await seed(db);
    await db.settingsDao.setProfile(name: 'Ada', email: 'ada@example.com');
    final String path = '${dir.path}/profile.sqlite';
    await db.backupTo(path);
    await db.eraseAll();
    expect((await db.settingsDao.get()).profileName, isNull);
    await db.restoreFrom(path);
    expect((await db.settingsDao.get()).profileName, 'Ada');
    expect((await db.settingsDao.get()).profileEmail, 'ada@example.com');
  });

  test('old database in Documents moves to app support once', () async {
    final Directory docs = await Directory('${dir.path}/docs').create();
    final Directory support = await Directory('${dir.path}/support').create();
    final AppDatabase old = AppDatabase(
      NativeDatabase(File('${docs.path}/expense_manager.sqlite')),
    );
    await old.settingsDao.setCurrency(code: 'NPR', symbol: 'Rs');
    await old.close();

    await AppDatabase.moveLegacyDatabase(from: docs.path, to: support.path);
    expect(File('${docs.path}/expense_manager.sqlite').existsSync(), isFalse);
    final AppDatabase moved = AppDatabase(
      NativeDatabase(File('${support.path}/expense_manager.sqlite')),
    );
    expect((await moved.settingsDao.get()).currencyCode, 'NPR');
    await moved.close();

    // Second launch: nothing to move, nothing overwritten.
    await AppDatabase.moveLegacyDatabase(from: docs.path, to: support.path);
    expect(File('${support.path}/expense_manager.sqlite').existsSync(), isTrue);
  });

  test('backup reports progress per batch and restores all rows', () async {
    await seed(db);
    final int cash = (await db.sourcesDao.getActive()).single.source.id;
    final int salary = await db.categoriesDao.add(
      name: 'Salary',
      kind: CategoryKind.income,
      icon: 'brief',
    );
    for (int i = 0; i < 249; i++) {
      await db.transactionsDao.add(
        TransactionDraft(
          type: TransactionType.income,
          amount: 100,
          sourceId: cash,
          categoryId: salary,
          occurredAt: DateTime(2026, 12, 1),
        ),
      );
    }
    final List<(int, int)> steps = <(int, int)>[];
    final String path = '${dir.path}/p.sqlite';
    await db.backupTo(path, onProgress: (int d, int t) => steps.add((d, t)));
    expect(steps, <(int, int)>[(0, 250), (100, 250), (200, 250), (250, 250)]);
    await db.eraseAll();
    await db.restoreFrom(path);
    expect(await db.countTransactions(), 250);
  });
}
