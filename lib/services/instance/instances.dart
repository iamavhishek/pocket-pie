import 'dart:async';

import 'package:flutter/foundation.dart';

import 'package:expense_manager_final/repositories/backup/backup_repo_impl.dart';
import 'package:expense_manager_final/repositories/settings/settings_repo_impl.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/files/file_service.dart';
import 'package:expense_manager_final/services/instance/instance.dart';
import 'package:expense_manager_final/services/lock/biometric_auth.dart';
import 'package:expense_manager_final/services/lock/pin_store.dart';
import 'package:expense_manager_final/services/notifications/reminder_service.dart';

Future<Instance>? _making;
Instance? _instance;

/// The [Instance] made by [makeInstance]. Throws [StateError] if it hasn't
/// finished yet.
Instance get instance =>
    _instance ??
    (throw StateError('Call makeInstance() before using instance.'));

/// Sets up every app-wide service once and returns them to `main`. Later or
/// concurrent calls return the same [Instance]. Pass [db] to use a test
/// database.
Future<Instance> makeInstance({AppDatabase? db}) =>
    _making ??= _make(db: db).then(
      (Instance value) => _instance = value,
      onError: (Object error, StackTrace stack) {
        _making = null; // allow a retry
        Error.throwWithStackTrace(error, stack);
      },
    );

/// Startup steps, in order. Add new services here and to [Instance].
Future<Instance> _make({AppDatabase? db}) async {
  // 1. Database: created and opened (migrations run) before the app starts.
  final AppDatabase database = db ?? await AppDatabase.makeInstance();

  // 2. Device services.
  final PinStore pinStore = SecurePinStore();
  final FileService files = DeviceFileService();
  final ReminderService reminders = LocalReminderService();
  final Instance made = Instance(
    db: database,
    pinStore: pinStore,
    biometrics: LocalBiometricAuth(),
    files: files,
    reminders: reminders,
  );

  // 3. Background chores. Failures here must not stop the app opening.
  if (db == null) {
    try {
      await reminders.init();
      await SettingsRepoImpl(
        database,
        reminders: reminders,
        pinStore: pinStore,
      ).syncReminder();
    } on Object catch (e, stack) {
      debugPrint('Reminder setup failed: $e\n$stack');
    }
    unawaited(
      BackupRepoImpl(
        database,
        files: files,
        pinStore: pinStore,
        reminders: reminders,
      ).autoBackUpIfDue().then(
        (_) {},
        onError: (Object e, StackTrace stack) =>
            debugPrint('Automatic backup failed: $e\n$stack'),
      ),
    );
  }

  return made;
}

/// Closes the services and clears the instance (tests, erase flows).
Future<void> disposeInstance() async {
  final Instance? current = _instance;
  _instance = null;
  _making = null;
  await current?.db.close();
}
