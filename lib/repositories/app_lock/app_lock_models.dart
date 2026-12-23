import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_lock_models.freezed.dart';

/// App-lock settings plus what the device supports.
@freezed
abstract class AppLockConfig with _$AppLockConfig {
  const factory AppLockConfig({
    required bool enabled,
    required bool biometric,
    required int lockAfterSeconds,

    /// The device can do Face ID / fingerprint.
    required bool biometricAvailable,

    /// "Face ID", "Fingerprint" or "Biometrics".
    required String biometricLabel,
  }) = _AppLockConfig;
}
