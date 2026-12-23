import 'dart:io';

import 'package:expense_manager_final/services/files/file_service.dart';
import 'package:expense_manager_final/services/lock/biometric_auth.dart';
import 'package:expense_manager_final/services/lock/pin_store.dart';
import 'package:expense_manager_final/services/notifications/reminder_service.dart';

/// In-memory PIN.
class FakePinStore implements PinStore {
  String? pin;

  @override
  Future<bool> hasPin() async => pin != null;

  @override
  Future<bool> verify(String value) async => pin == value;

  @override
  Future<void> save(String value) async => pin = value;

  @override
  Future<void> clear() async => pin = null;
}

/// Biometrics that pass (or fail) on demand.
class FakeBiometrics implements BiometricAuth {
  bool available = false;
  bool passes = true;
  int prompts = 0;

  @override
  Future<bool> isAvailable() async => available;

  @override
  Future<String> label() async => 'Face ID';

  @override
  Future<bool> authenticate(String reason) async {
    prompts++;
    return passes;
  }
}

/// Files in a temp folder; the next pick and share are scripted.
class FakeFileService implements FileService {
  FakeFileService(this.root);

  final Directory root;
  PickedFile? nextPick;
  final List<String> shared = <String>[];
  final List<String> savedCopies = <String>[];

  @override
  bool backupsVisible = true;

  @override
  Future<bool> saveCopy(String path) async {
    savedCopies.add(path);
    return true;
  }

  @override
  Future<Directory> backupDir() =>
      Directory('${root.path}/Backups').create(recursive: true);

  @override
  Future<Directory> tempDir() =>
      Directory('${root.path}/tmp').create(recursive: true);

  @override
  Future<bool> share(String path, {String? subject}) async {
    shared.add(path);
    return true;
  }

  @override
  Future<PickedFile?> pickFile() async => nextPick;
}

/// Records the reminder schedule.
class FakeReminderService implements ReminderService {
  int? scheduledMinutes;
  bool granted = true;

  @override
  Future<void> init() async {}

  @override
  Future<bool> requestPermission() async => granted;

  @override
  Future<void> scheduleDaily(int minutes) async => scheduledMinutes = minutes;

  @override
  Future<void> cancel() async => scheduledMinutes = null;
}
