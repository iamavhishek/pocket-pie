import 'dart:io';

import 'package:expense_manager_final/repositories/backup/backup_models.dart';
import 'package:expense_manager_final/repositories/backup/backup_repo.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/files/file_service.dart';
import 'package:expense_manager_final/services/lock/pin_store.dart';
import 'package:expense_manager_final/services/notifications/reminder_service.dart';

/// [BackupRepo] backed by SQLite `VACUUM INTO` / `ATTACH`.
class BackupRepoImpl implements BackupRepo {
  BackupRepoImpl(
    this._db, {
    required this._files,
    required this._pinStore,
    required this._reminders,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final AppDatabase _db;
  final FileService _files;
  final PinStore _pinStore;
  final ReminderService _reminders;
  final DateTime Function() _now;

  /// Automatic backups kept; older ones are deleted.
  static const int keepAuto = 5;

  static const String _autoPrefix = 'auto-';

  @override
  Future<BackupInfo> fetchInfo() async {
    final SettingsEntry s = await _db.settingsDao.get();
    return BackupInfo(
      lastBackupAt: s.lastBackupAt,
      transactionCount: await _db.countTransactions(),
      autoBackup: s.autoBackup,
    );
  }

  static String _two(int n) => n.toString().padLeft(2, '0');

  /// `expense-manager-2026-12-23-2141.sqlite`
  static String fileName(DateTime t, {bool auto = false}) =>
      '${auto ? _autoPrefix : ''}expense-manager-'
      '${t.year}-${_two(t.month)}-${_two(t.day)}-'
      '${_two(t.hour)}${_two(t.minute)}${_two(t.second)}.sqlite';

  Future<String> _write({
    required bool auto,
    void Function(int done, int total)? onProgress,
  }) async {
    final DateTime at = _now();
    final Directory dir = await _files.backupDir();
    final String path = '${dir.path}/${fileName(at, auto: auto)}';
    final File file = File(path);
    if (file.existsSync()) await file.delete();
    await _db.backupTo(path, onProgress: onProgress);
    await _db.settingsDao.setLastBackupAt(at);
    return path;
  }

  @override
  bool get backupsVisible => _files.backupsVisible;

  @override
  Future<String> backUp({
    void Function(int done, int total)? onProgress,
  }) async {
    final String path = await _write(auto: false, onProgress: onProgress);
    if (!_files.backupsVisible) await _files.saveCopy(path);
    return path;
  }

  @override
  Future<void> share(String path) =>
      _files.share(path, subject: 'Expense Manager backup');

  @override
  Future<BackupFile?> pickFile() async {
    final PickedFile? f = await _files.pickFile();
    return f == null ? null : BackupFile(name: f.name, path: f.path);
  }

  @override
  Future<void> restore(BackupFile file) async {
    await _db.restoreFrom(file.path);
    // The PIN isn't in backups. A backup from another device (or from
    // before an erase) may turn lock on with no PIN: turn it off.
    final SettingsEntry s = await _db.settingsDao.get();
    if (s.appLockEnabled && !await _pinStore.hasPin()) {
      await _db.settingsDao.setAppLock(enabled: false, biometric: false);
    }
    // Apply the restored reminder to the OS.
    if (s.reminderEnabled) {
      await _reminders.scheduleDaily(s.reminderMinutes);
    } else {
      await _reminders.cancel();
    }
  }

  @override
  Future<void> setAutoBackup(bool enabled) =>
      _db.settingsDao.setAutoBackup(enabled);

  @override
  Future<bool> autoBackUpIfDue() async {
    final SettingsEntry s = await _db.settingsDao.get();
    if (!s.autoBackup || !s.onboardingComplete) return false;
    final DateTime? last = s.lastBackupAt;
    final DateTime now = _now();
    if (last != null && !last.isBefore(lastSundayNight(now))) return false;
    await _write(auto: true);
    await _prune();
    return true;
  }

  /// The most recent Sunday 9:00 PM at or before [now]. Automatic backup
  /// ("Weekly, Sunday night") is due once this passes; it runs on the next
  /// app open, since the app can't run in the background.
  static DateTime lastSundayNight(DateTime now) {
    final DateTime sunday = DateTime(
      now.year,
      now.month,
      now.day - now.weekday % 7,
      21,
    );
    return sunday.isAfter(now)
        ? DateTime(sunday.year, sunday.month, sunday.day - 7, 21)
        : sunday;
  }

  Future<void> _prune() async {
    final Directory dir = await _files.backupDir();
    final List<File> auto =
        dir
            .listSync()
            .whereType<File>()
            .where(
              (File f) =>
                  f.uri.pathSegments.last.startsWith(_autoPrefix) &&
                  f.path.endsWith('.sqlite'),
            )
            .toList()
          ..sort((File a, File b) => b.path.compareTo(a.path));
    for (final File f in auto.skip(keepAuto)) {
      await f.delete();
    }
  }
}
