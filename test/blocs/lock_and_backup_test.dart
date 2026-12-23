import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:expense_manager_final/blocs/app_lock/app_lock_bloc.dart';
import 'package:expense_manager_final/blocs/backup/backup_bloc.dart';
import 'package:expense_manager_final/blocs/export/export_bloc.dart';
import 'package:expense_manager_final/blocs/pin_entry/pin_entry_bloc.dart';
import 'package:expense_manager_final/blocs/settings_mutation/settings_mutation_bloc.dart';
import 'package:expense_manager_final/repositories/app_lock/app_lock_repo_impl.dart';
import 'package:expense_manager_final/repositories/backup/backup_models.dart';
import 'package:expense_manager_final/repositories/backup/backup_repo_impl.dart';
import 'package:expense_manager_final/repositories/export/export_repo_impl.dart';
import 'package:expense_manager_final/repositories/settings/settings_repo_impl.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/utils/date_ranges.dart';

import '../helpers/fakes.dart';
import '../helpers/test_env.dart';

void main() {
  late TestEnv env;
  late Directory dir;
  late FakePinStore pins;
  late FakeBiometrics bio;
  late FakeFileService files;
  late FakeReminderService reminders;
  late AppLockRepoImpl lockRepo;
  late DateTime now;

  setUp(() async {
    env = await TestEnv.create();
    dir = await Directory.systemTemp.createTemp('lock_backup_test');
    pins = FakePinStore();
    bio = FakeBiometrics();
    files = FakeFileService(dir);
    reminders = FakeReminderService();
    lockRepo = AppLockRepoImpl(env.db, pinStore: pins, biometrics: bio);
    now = TestEnv.day;
  });
  tearDown(() async {
    await env.close();
    await dir.delete(recursive: true);
  });

  Future<S> next<S>(Stream<S> stream, bool Function(S) test) =>
      stream.firstWhere(test).timeout(const Duration(seconds: 5));

  group('AppLockBloc', () {
    test('opens when lock is off', () async {
      final AppLockBloc bloc = AppLockBloc(repo: lockRepo)
        ..add(const AppLockEvent.started());
      final AppLockState s = await next(
        bloc.stream,
        (AppLockState s) => s.status != AppLockStatus.checking,
      );
      expect(s.status, AppLockStatus.open);
      await bloc.close();
    });

    test('lock on without a PIN counts as off (never trapped)', () async {
      await env.db.settingsDao.setAppLock(enabled: true);
      final AppLockBloc bloc = AppLockBloc(repo: lockRepo)
        ..add(const AppLockEvent.started());
      final AppLockState s = await next(
        bloc.stream,
        (AppLockState s) => s.status != AppLockStatus.checking,
      );
      expect(s.status, AppLockStatus.open);
      await bloc.close();
    });

    test('locked on start; wrong PIN, then right PIN opens', () async {
      await lockRepo.enable('1234');
      final AppLockBloc bloc = AppLockBloc(repo: lockRepo)
        ..add(const AppLockEvent.started());
      await next(
        bloc.stream,
        (AppLockState s) => s.status == AppLockStatus.locked,
      );
      for (final String d in '1111'.split('')) {
        bloc.add(AppLockEvent.digitPressed(d));
      }
      AppLockState s = await next(bloc.stream, (AppLockState s) => s.wrong);
      expect(s.digits, '');
      expect(s.status, AppLockStatus.locked);
      for (final String d in '1234'.split('')) {
        bloc.add(AppLockEvent.digitPressed(d));
      }
      s = await next(
        bloc.stream,
        (AppLockState s) => s.status == AppLockStatus.open,
      );
      expect(s.digits, '');
      await bloc.close();
    });

    test('locks on resume only after the lock delay', () async {
      await lockRepo.enable('1234');
      await lockRepo.setLockAfter(60);
      await env.db.settingsDao.setAppLock(enabled: false);
      final AppLockBloc bloc = AppLockBloc(repo: lockRepo, now: () => now)
        ..add(const AppLockEvent.started());
      await next(
        bloc.stream,
        (AppLockState s) => s.status == AppLockStatus.open,
      );
      await env.db.settingsDao.setAppLock(enabled: true);
      bloc.add(const AppLockEvent.configRefreshed());
      await next(bloc.stream, (AppLockState s) => s.config?.enabled ?? false);
      expect(bloc.state.status, AppLockStatus.open);

      // Handlers run async: let each one read the clock before moving it.
      Future<void> tick() => Future<void>.delayed(Duration.zero);
      bloc.add(const AppLockEvent.backgrounded());
      await tick();
      now = now.add(const Duration(seconds: 30));
      bloc.add(const AppLockEvent.resumed());
      await tick();
      expect(bloc.state.status, AppLockStatus.open);

      bloc.add(const AppLockEvent.backgrounded());
      await tick();
      now = now.add(const Duration(seconds: 61));
      bloc.add(const AppLockEvent.resumed());
      await next(
        bloc.stream,
        (AppLockState s) => s.status == AppLockStatus.locked,
      );
      await bloc.close();
    });

    test('biometric unlock when available and turned on', () async {
      bio.available = true;
      await lockRepo.enable('1234');
      final AppLockBloc bloc = AppLockBloc(repo: lockRepo)
        ..add(const AppLockEvent.started());
      final AppLockState locked = await next(
        bloc.stream,
        (AppLockState s) => s.status == AppLockStatus.locked,
      );
      expect(locked.config!.biometric, isTrue);
      bloc.add(const AppLockEvent.biometricRequested());
      await next(
        bloc.stream,
        (AppLockState s) => s.status == AppLockStatus.open,
      );
      expect(bio.prompts, 1);
      await bloc.close();
    });
  });

  group('PinEntryBloc', () {
    void type(PinEntryBloc b, String pin) {
      for (final String d in pin.split('')) {
        b.add(PinEntryEvent.digitPressed(d));
      }
    }

    test('create: mismatch starts over, match returns the PIN', () async {
      final PinEntryBloc b = PinEntryBloc(
        repo: lockRepo,
        mode: PinEntryMode.create,
      );
      type(b, '1234');
      await next(b.stream, (PinEntryState s) => s.step == PinEntryStep.confirm);
      type(b, '9999');
      PinEntryState s = await next(
        b.stream,
        (PinEntryState s) => s.error == PinEntryError.mismatch,
      );
      expect(s.step, PinEntryStep.enter);
      type(b, '2468');
      await next(b.stream, (PinEntryState s) => s.step == PinEntryStep.confirm);
      type(b, '2468');
      s = await next(b.stream, (PinEntryState s) => s.result != null);
      expect(s.result, '2468');
      await b.close();
    });

    test('verify: wrong PIN errors, right PIN returns it', () async {
      await pins.save('1357');
      final PinEntryBloc b = PinEntryBloc(
        repo: lockRepo,
        mode: PinEntryMode.verify,
      );
      type(b, '0000');
      await next(b.stream, (PinEntryState s) => s.error == PinEntryError.wrong);
      type(b, '1357');
      final PinEntryState s = await next(
        b.stream,
        (PinEntryState s) => s.result != null,
      );
      expect(s.result, '1357');
      await b.close();
    });
  });

  group('Backup', () {
    BackupRepoImpl repo() => BackupRepoImpl(
      env.db,
      files: files,
      pinStore: pins,
      reminders: reminders,
      now: () => now,
    );

    test('back up, then restore a bad file shows its name', () async {
      final BackupBloc bloc = BackupBloc(repo: repo())
        ..add(const BackupEvent.fetched());
      BackupState s = await next(
        bloc.stream,
        (BackupState s) => s.info != null,
      );
      expect(s.info!.lastBackupAt, isNull);

      bloc.add(const BackupEvent.backUpRequested());
      s = await next(
        bloc.stream,
        (BackupState s) => s.result == BackupResult.backedUp,
      );
      expect(s.info!.lastBackupAt, now);
      expect(File(s.savedPath!).existsSync(), isTrue);

      final File junk = File('${dir.path}/receipts.pdf')
        ..writeAsStringSync('%PDF');
      files.nextPick = (name: 'receipts.pdf', path: junk.path);
      bloc.add(const BackupEvent.restorePicked());
      await next(bloc.stream, (BackupState s) => s.pending != null);
      bloc.add(const BackupEvent.restoreConfirmed());
      s = await next(bloc.stream, (BackupState s) => s.failedFile != null);
      expect(s.failedFile, 'receipts.pdf');
      expect(s.status, BackupStatus.ready);
      await bloc.close();
    });

    test('where backups are private, Back up now saves a copy', () async {
      files.backupsVisible = false;
      final String path = await repo().backUp();
      expect(files.savedCopies, <String>[path]);
      files.backupsVisible = true;
      await repo().backUp();
      expect(files.savedCopies, hasLength(1));
    });

    test(
      'restore turns lock off when there is no PIN, and applies the reminder',
      () async {
        await lockRepo.enable('1234');
        await env.db.settingsDao.setReminder(enabled: true, minutes: 1290);
        final String path = await repo().backUp();
        await pins.clear(); // e.g. a new phone
        await env.db.settingsDao.setReminder(enabled: false);

        await repo().restore(BackupFile(name: 'b.sqlite', path: path));
        final SettingsEntry s = await env.db.settingsDao.get();
        expect(s.appLockEnabled, isFalse);
        expect(s.reminderEnabled, isTrue);
        expect(reminders.scheduledMinutes, 1290);
      },
    );

    test('Sunday night is the weekly cut-off', () {
      expect(
        BackupRepoImpl.lastSundayNight(DateTime(2026, 12, 23, 13)),
        DateTime(2026, 12, 20, 21),
      );
      expect(
        BackupRepoImpl.lastSundayNight(DateTime(2026, 12, 27, 20)),
        DateTime(2026, 12, 20, 21),
      );
      expect(
        BackupRepoImpl.lastSundayNight(DateTime(2026, 12, 27, 22)),
        DateTime(2026, 12, 27, 21),
      );
    });

    test('automatic backup runs weekly and keeps the last five', () async {
      await env.db.settingsDao.completeOnboarding();
      final BackupRepoImpl r = repo();
      expect(await r.autoBackUpIfDue(), isFalse, reason: 'off by default');
      await r.setAutoBackup(true);
      expect(await r.autoBackUpIfDue(), isTrue);
      now = now.add(const Duration(days: 3));
      expect(await r.autoBackUpIfDue(), isFalse, reason: 'not a week yet');
      for (int i = 0; i < 6; i++) {
        now = now.add(const Duration(days: 7));
        expect(await r.autoBackUpIfDue(), isTrue);
      }
      final List<FileSystemEntity> saved = (await files.backupDir()).listSync();
      expect(saved.length, BackupRepoImpl.keepAuto);
    });
  });

  group('Export', () {
    test('counts by range and source, writes a CSV and shares it', () async {
      await env.transactions.add(
        TransactionDraft(
          type: TransactionType.expense,
          amount: 500,
          sourceId: env.cash,
          categoryId: env.food,
          occurredAt: TestEnv.day,
        ),
      );
      await env.transactions.add(
        TransactionDraft(
          type: TransactionType.expense,
          amount: 700,
          sourceId: env.cash,
          categoryId: env.food,
          occurredAt: DateTime(2025, 1, 5),
        ),
      );
      final ExportBloc bloc = ExportBloc(
        repo: ExportRepoImpl(
          transactions: env.transactions,
          files: files,
          now: () => TestEnv.day,
        ),
        now: () => TestEnv.day,
      )..add(const ExportEvent.started());
      ExportState s = await next(
        bloc.stream,
        (ExportState s) => s.status == ExportStatus.ready,
      );
      expect(s.count, 1, reason: 'this month');
      bloc.add(const ExportEvent.presetChanged(DatePreset.allTime));
      s = await next(bloc.stream, (ExportState s) => s.count == 2);
      bloc.add(ExportEvent.sourcesChanged(<int>{env.credit}));
      s = await next(bloc.stream, (ExportState s) => s.count == 0);
      bloc.add(const ExportEvent.sourcesChanged(<int>{}));
      await next(bloc.stream, (ExportState s) => s.count == 2);
      bloc.add(const ExportEvent.exportRequested());
      await next(bloc.stream, (ExportState s) => s.status == ExportStatus.done);
      expect(files.shared.single, endsWith('expenses-2026-12-23.csv'));
      final List<String> lines = File(files.shared.single).readAsLinesSync();
      expect(lines.first, startsWith('Date,Type,Amount'));
      expect(lines.length, 3);
      await bloc.close();
    });
  });

  group('Reminder', () {
    test('turning it on schedules; denied permission saves nothing', () async {
      final SettingsRepoImpl settings = SettingsRepoImpl(
        env.db,
        reminders: reminders,
        pinStore: pins,
      );
      final SettingsMutationBloc bloc = SettingsMutationBloc(repo: settings);
      bloc.add(
        const SettingsMutationEvent.reminderChanged(
          enabled: true,
          minutes: 1230,
        ),
      );
      await next(
        bloc.stream,
        (SettingsMutationState s) => s.status == SettingsMutationStatus.success,
      );
      expect(reminders.scheduledMinutes, 1230);

      bloc.add(const SettingsMutationEvent.reminderChanged(enabled: false));
      await next(
        bloc.stream,
        (SettingsMutationState s) =>
            s.action == SettingsMutationAction.reminderChanged &&
            s.status == SettingsMutationStatus.success,
      );
      expect(reminders.scheduledMinutes, isNull);

      reminders.granted = false;
      bloc.add(const SettingsMutationEvent.reminderChanged(enabled: true));
      final SettingsMutationState s = await next(
        bloc.stream,
        (SettingsMutationState s) =>
            s.action == SettingsMutationAction.reminderDenied,
      );
      expect(s.status, SettingsMutationStatus.success);
      expect((await env.db.settingsDao.get()).reminderEnabled, isFalse);
      expect(reminders.scheduledMinutes, isNull);
      await bloc.close();
    });

    test('erase clears the PIN and cancels the reminder', () async {
      final SettingsRepoImpl settings = SettingsRepoImpl(
        env.db,
        reminders: reminders,
        pinStore: pins,
      );
      await pins.save('1234');
      await settings.setReminder(enabled: true, minutes: 1200);
      await settings.eraseAll();
      expect(await pins.hasPin(), isFalse);
      expect(reminders.scheduledMinutes, isNull);
    });
  });
}
