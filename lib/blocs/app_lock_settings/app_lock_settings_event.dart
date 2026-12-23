part of 'app_lock_settings_bloc.dart';

@freezed
sealed class AppLockSettingsEvent with _$AppLockSettingsEvent {
  const factory AppLockSettingsEvent.fetched() = AppLockSettingsFetched;

  /// Turns lock on with a new [pin].
  const factory AppLockSettingsEvent.enabled(String pin) =
      AppLockSettingsEnabled;

  /// Turns lock off (the UI checks the PIN first).
  const factory AppLockSettingsEvent.disabled() = AppLockSettingsDisabled;

  const factory AppLockSettingsEvent.biometricChanged(bool enabled) =
      AppLockSettingsBiometricChanged;

  const factory AppLockSettingsEvent.lockAfterChanged(int seconds) =
      AppLockSettingsLockAfterChanged;

  const factory AppLockSettingsEvent.pinChanged(String pin) =
      AppLockSettingsPinChanged;
}
