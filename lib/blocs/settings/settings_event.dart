part of 'settings_bloc.dart';

@freezed
sealed class SettingsEvent with _$SettingsEvent {
  /// Loads settings (app start, after a settings write or erase).
  const factory SettingsEvent.fetched() = SettingsFetched;
}
