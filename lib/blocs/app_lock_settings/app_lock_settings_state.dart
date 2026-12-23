part of 'app_lock_settings_bloc.dart';

enum AppLockSettingsStatus { loading, ready, saving, failure }

/// What the last successful save did, for the snackbar.
enum AppLockSettingsAction { enabled, disabled, changed, pinChanged }

@freezed
abstract class AppLockSettingsState with _$AppLockSettingsState {
  const factory AppLockSettingsState({
    @Default(AppLockSettingsStatus.loading) AppLockSettingsStatus status,
    AppLockConfig? config,
    AppLockSettingsAction? action,
  }) = _AppLockSettingsState;
}
