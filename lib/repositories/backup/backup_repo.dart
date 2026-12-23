import 'package:expense_manager_final/repositories/backup/backup_models.dart';

/// Backups of the whole database to the device's Files folder, and
/// restoring from a picked file.
abstract interface class BackupRepo {
  /// Last backup time, transaction count and the auto-backup switch.
  Future<BackupInfo> fetchInfo();

  /// Saves a backup now. Returns the file's path. Where the backup folder
  /// is private (Android), also asks where to save a copy.
  /// [onProgress] gets (transactions copied, total).
  Future<String> backUp({void Function(int done, int total)? onProgress});

  /// Whether backups show in the device's Files app (iOS).
  bool get backupsVisible;

  /// Opens the share sheet for a backup file (save to Drive, AirDrop…).
  Future<void> share(String path);

  /// Lets the user pick a file. Null when cancelled.
  Future<BackupFile?> pickFile();

  /// Replaces all data with [file]. Throws `InvalidBackupException` when
  /// it isn't a backup; nothing changes then.
  Future<void> restore(BackupFile file);

  Future<void> setAutoBackup(bool enabled);

  /// Makes a backup when automatic backup is on and none was made since
  /// the last Sunday 9:00 PM. True if one was made.
  Future<bool> autoBackUpIfDue();
}
