part of 'settings_bloc.dart';

enum SettingsStatus { initial, loading, loaded, failure }

@freezed
abstract class SettingsState with _$SettingsState {
  const SettingsState._();

  const factory SettingsState({
    @Default(SettingsStatus.initial) SettingsStatus status,

    /// Null until the first fetch finishes.
    SettingsEntry? settings,
    Object? error,
  }) = _SettingsState;

  ThemePreference get theme =>
      settings?.themePreference ?? ThemePreference.system;

  String get currencySymbol => settings?.currencySymbol ?? r'$';

  bool get onboardingComplete => settings?.onboardingComplete ?? false;
}
