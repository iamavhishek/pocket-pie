import 'package:freezed_annotation/freezed_annotation.dart';

part 'backup_models.freezed.dart';

/// What the Backup & restore screen shows.
@freezed
abstract class BackupInfo with _$BackupInfo {
  const factory BackupInfo({
    DateTime? lastBackupAt,
    required int transactionCount,
    required bool autoBackup,
  }) = _BackupInfo;
}

/// A picked file: shown name and local path.
@freezed
abstract class BackupFile with _$BackupFile {
  const factory BackupFile({required String name, required String path}) =
      _BackupFile;
}
