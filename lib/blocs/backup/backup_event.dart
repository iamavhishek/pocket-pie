part of 'backup_bloc.dart';

@freezed
sealed class BackupEvent with _$BackupEvent {
  const factory BackupEvent.fetched() = BackupFetched;

  const factory BackupEvent.backUpRequested() = BackupBackUpRequested;

  /// Share sheet for a saved backup (Save to Files, Drive…).
  const factory BackupEvent.shareRequested(String path) = BackupShareRequested;

  /// Opens the file picker.
  const factory BackupEvent.restorePicked() = BackupRestorePicked;

  /// The user agreed to replace all data with the picked file.
  const factory BackupEvent.restoreConfirmed() = BackupRestoreConfirmed;

  const factory BackupEvent.restoreCancelled() = BackupRestoreCancelled;

  const factory BackupEvent.autoChanged(bool enabled) = BackupAutoChanged;

  const factory BackupEvent.resultCleared() = BackupResultCleared;
}
