part of 'onboarding_bloc.dart';

@freezed
sealed class OnboardingEvent with _$OnboardingEvent {
  /// Next step (also Skip). Blocked on the source step without a name.
  const factory OnboardingEvent.nextPressed() = OnboardingNextPressed;

  const factory OnboardingEvent.backPressed() = OnboardingBackPressed;

  const factory OnboardingEvent.currencyPicked({
    required String code,
    required String symbol,
  }) = OnboardingCurrencyPicked;

  /// First source. Fields left null keep their value.
  const factory OnboardingEvent.sourceChanged({
    String? name,
    SourceType? type,
    int? openingBalance,
  }) = OnboardingSourceChanged;

  const factory OnboardingEvent.categoryToggled(StarterCategory category) =
      OnboardingCategoryToggled;

  /// "Not now" sends `enabled: false`. [minutes] after midnight.
  const factory OnboardingEvent.reminderChanged({
    required bool enabled,
    int? minutes,
  }) = OnboardingReminderChanged;

  /// Saves every choice at once.
  const factory OnboardingEvent.finished() = OnboardingFinished;
}
