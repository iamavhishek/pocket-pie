part of 'app_lock_bloc.dart';

@freezed
sealed class AppLockEvent with _$AppLockEvent {
  /// App launch: lock if App lock is on.
  const factory AppLockEvent.started() = AppLockStarted;

  /// Re-reads the settings (after App lock settings, restore, erase).
  const factory AppLockEvent.configRefreshed() = AppLockConfigRefreshed;

  /// The app left the screen.
  const factory AppLockEvent.backgrounded() = AppLockBackgrounded;

  /// The app is back; locks if it was away long enough.
  const factory AppLockEvent.resumed() = AppLockResumed;

  const factory AppLockEvent.digitPressed(String digit) = AppLockDigitPressed;

  const factory AppLockEvent.deletePressed() = AppLockDeletePressed;

  /// Shows the Face ID / fingerprint prompt.
  const factory AppLockEvent.biometricRequested() = AppLockBiometricRequested;
}
