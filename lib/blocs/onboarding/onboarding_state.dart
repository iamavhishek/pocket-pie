part of 'onboarding_bloc.dart';

enum OnboardingStatus { idle, saving, success, failure }

enum OnboardingStep { welcome, currency, source, categories, reminder }

@freezed
abstract class OnboardingState with _$OnboardingState {
  const OnboardingState._();

  const factory OnboardingState({
    @Default(OnboardingStep.welcome) OnboardingStep step,
    @Default('USD') String currencyCode,
    @Default(r'$') String currencySymbol,
    @Default('Cash') String sourceName,
    @Default(SourceType.cash) SourceType sourceType,

    /// Minor units.
    @Default(0) int openingBalance,

    /// True after Next with an empty source name.
    @Default(false) bool sourceNameMissing,
    @Default(<StarterCategory>{}) Set<StarterCategory> categories,
    @Default(true) bool reminderEnabled,

    /// Minutes after midnight; 1200 = 8:00 PM.
    @Default(1200) int reminderMinutes,
    @Default(OnboardingStatus.idle) OnboardingStatus status,

    /// Null for an unexpected error.
    DbException? error,
  }) = _OnboardingState;

  bool get isLastStep => step == OnboardingStep.values.last;

  bool isSelected(StarterCategory category) => categories.contains(category);

  /// 1-based step number, for the "step 3 of 4" dots (welcome excluded).
  int get stepNumber => step.index;

  int get stepCount => OnboardingStep.values.length - 1;
}
