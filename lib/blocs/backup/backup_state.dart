part of 'backup_bloc.dart';

enum BackupStatus { loading, ready, loadFailed, backingUp, restoring }

/// One-off outcome for a snackbar or a refresh; cleared after.
enum BackupResult { backedUp, backupFailed, restored, pickFailed, saveFailed }

@freezed
abstract class BackupState with _$BackupState {
  const BackupState._();

  const factory BackupState({
    @Default(BackupStatus.loading) BackupStatus status,
    BackupInfo? info,

    /// Picked file waiting for the user to confirm the restore.
    BackupFile? pending,

    /// Name of the file the last restore rejected (error banner).
    String? failedFile,
    BackupResult? result,

    /// Path of the backup just made (Share action).
    String? savedPath,

    /// Backup progress: transactions copied of [progressTotal].
    @Default(0) int progressDone,
    @Default(0) int progressTotal,
  }) = _BackupState;

  bool get busy =>
      status == BackupStatus.backingUp || status == BackupStatus.restoring;
}
