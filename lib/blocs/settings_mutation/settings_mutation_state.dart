part of 'settings_mutation_bloc.dart';

enum SettingsMutationStatus { idle, saving, success, failure }

enum SettingsMutationAction {
  currencyChanged,
  themeChanged,
  profileChanged,
  reminderChanged,

  /// Notification permission refused; nothing saved.
  reminderDenied,
  erased,
}

@freezed
abstract class SettingsMutationState with _$SettingsMutationState {
  const factory SettingsMutationState({
    @Default(SettingsMutationStatus.idle) SettingsMutationStatus status,
    SettingsMutationAction? action,

    /// Null for an unexpected error.
    DbException? error,
  }) = _SettingsMutationState;
}
