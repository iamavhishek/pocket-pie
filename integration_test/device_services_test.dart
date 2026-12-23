// Runs the real plugins on a simulator or device:
// flutter test integration_test -d <device>
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:expense_manager_final/repositories/backup/backup_models.dart';
import 'package:expense_manager_final/repositories/backup/backup_repo_impl.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/services/files/file_service.dart';
import 'package:expense_manager_final/services/lock/biometric_auth.dart';
import 'package:expense_manager_final/services/lock/pin_store.dart';
import 'package:expense_manager_final/services/notifications/reminder_service.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('PIN is kept in the keystore', (WidgetTester t) async {
    final SecurePinStore pins = SecurePinStore();
    await pins.clear();
    expect(await pins.hasPin(), isFalse);
    await pins.save('4826');
    expect(await pins.verify('4826'), isTrue);
    expect(await pins.verify('0000'), isFalse);
    await pins.clear();
    expect(await pins.hasPin(), isFalse);
  });

  testWidgets('biometrics: availability, label and prompt', (
    WidgetTester t,
  ) async {
    final LocalBiometricAuth bio = LocalBiometricAuth();
    final bool available = await bio.isAvailable();
    final String label = await bio.label();
    // ignore: avoid_print
    print('biometrics available: $available, label: $label');
    expect(label, isNotEmpty);
    if (Platform.environment['EXPECT_FACE_ID'] == '1' || available) {
      expect(available, isTrue);
      expect(label, 'Face ID');
      // The host script answers the prompt with a matching face.
      final bool passed = await bio.authenticate('Unlock Expense Manager');
      // ignore: avoid_print
      print('biometric prompt passed: $passed');
      expect(passed, isTrue);
    }
  });

  testWidgets('daily reminder is scheduled and cancelled', (
    WidgetTester t,
  ) async {
    final FlutterLocalNotificationsPlugin plugin =
        FlutterLocalNotificationsPlugin();
    final LocalReminderService reminders = LocalReminderService(plugin);
    await reminders.init();
    final bool allowed =
        (await plugin
                .resolvePlatformSpecificImplementation<
                  IOSFlutterLocalNotificationsPlugin
                >()
                ?.checkPermissions())
            ?.isEnabled ??
        true;
    await reminders.scheduleDaily(20 * 60);
    List<PendingNotificationRequest> pending = await plugin
        .pendingNotificationRequests();
    // iOS drops requests silently until the user allows notifications.
    // ignore: avoid_print
    print('notifications allowed: $allowed, pending: ${pending.length}');
    if (allowed) {
      expect(pending.map((PendingNotificationRequest p) => p.id), contains(1));
    }
    await reminders.cancel();
    pending = await plugin.pendingNotificationRequests();
    expect(pending.where((PendingNotificationRequest p) => p.id == 1), isEmpty);
  });

  testWidgets('backup to the real Backups folder and restore', (
    WidgetTester t,
  ) async {
    final DeviceFileService files = DeviceFileService();
    final AppDatabase db = await AppDatabase.makeInstance(
      NativeDatabase.memory(),
    );
    await db.sourcesDao.add(name: 'Cash', type: SourceType.cash);
    final BackupRepoImpl repo = BackupRepoImpl(
      db,
      files: files,
      pinStore: SecurePinStore(),
      reminders: LocalReminderService(),
    );
    final String path = await repo.backUp();
    expect(File(path).existsSync(), isTrue);
    expect(path, contains('/Documents/Backups/'));

    await db.eraseAll();
    await repo.restore(BackupFile(name: 'b', path: path));
    expect((await db.sourcesDao.getActive()).single.source.name, 'Cash');

    final File junk = File('${(await files.tempDir()).path}/junk.pdf')
      ..writeAsStringSync('%PDF');
    await expectLater(
      repo.restore(BackupFile(name: 'junk.pdf', path: junk.path)),
      throwsA(isA<InvalidBackupException>()),
    );
    await File(path).delete();
    await db.close();
  });
}
