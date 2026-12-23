part of 'settings_mutation_bloc.dart';

@freezed
sealed class SettingsMutationEvent with _$SettingsMutationEvent {
  /// Changes the symbol only; amounts aren't converted.
  const factory SettingsMutationEvent.currencyChanged({
    required String code,
    required String symbol,
  }) = SettingsMutationCurrencyChanged;

  const factory SettingsMutationEvent.themeChanged(ThemePreference theme) =
      SettingsMutationThemeChanged;

  /// Blank text clears the field.
  const factory SettingsMutationEvent.profileChanged({
    required String name,
    required String email,
  }) = SettingsMutationProfileChanged;

  /// [minutes] after local midnight; 1200 = 8:00 PM. Null keeps the time.
  const factory SettingsMutationEvent.reminderChanged({
    required bool enabled,
    int? minutes,
  }) = SettingsMutationReminderChanged;

  /// Deletes all data. The UI asks the user to type ERASE first.
  const factory SettingsMutationEvent.eraseAllRequested() =
      SettingsMutationEraseAllRequested;

  const factory SettingsMutationEvent.resultCleared() =
      SettingsMutationResultCleared;
}
