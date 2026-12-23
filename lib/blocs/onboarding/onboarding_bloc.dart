import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/category/category_repo.dart';
import 'package:expense_manager_final/repositories/settings/settings_repo.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';

part 'onboarding_bloc.freezed.dart';
part 'onboarding_event.dart';
part 'onboarding_state.dart';

/// Onboarding steps: welcome, currency, first source, starter categories,
/// reminder. Choices stay in memory and are saved together on finish. On
/// success, refetch SettingsBloc so the app leaves onboarding.
class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  OnboardingBloc({
    required this._settingsRepo,
    required CategoryRepo categoryRepo,
  }) : _starters = categoryRepo.starters,
       super(
         OnboardingState(
           categories: categoryRepo.starters
               .where((StarterCategory s) => s.selectedByDefault)
               .toSet(),
         ),
       ) {
    on<OnboardingNextPressed>(_onNext);
    on<OnboardingBackPressed>(_onBack);
    on<OnboardingCurrencyPicked>(
      (OnboardingCurrencyPicked e, Emitter<OnboardingState> emit) =>
          emit(state.copyWith(currencyCode: e.code, currencySymbol: e.symbol)),
    );
    on<OnboardingSourceChanged>(
      (OnboardingSourceChanged e, Emitter<OnboardingState> emit) => emit(
        state.copyWith(
          sourceName: e.name ?? state.sourceName,
          sourceType: e.type ?? state.sourceType,
          openingBalance: e.openingBalance ?? state.openingBalance,
          sourceNameMissing: false,
          status: OnboardingStatus.idle,
          error: null,
        ),
      ),
    );
    on<OnboardingCategoryToggled>((
      OnboardingCategoryToggled e,
      Emitter<OnboardingState> emit,
    ) {
      final Set<StarterCategory> next = <StarterCategory>{...state.categories};
      if (!next.remove(e.category)) next.add(e.category);
      emit(state.copyWith(categories: next));
    });
    on<OnboardingReminderChanged>(
      (OnboardingReminderChanged e, Emitter<OnboardingState> emit) => emit(
        state.copyWith(
          reminderEnabled: e.enabled,
          reminderMinutes: e.minutes ?? state.reminderMinutes,
        ),
      ),
    );
    on<OnboardingFinished>(_onFinished);
  }

  final SettingsRepo _settingsRepo;
  final List<StarterCategory> _starters;

  /// All starter categories, for the categories step.
  List<StarterCategory> get starters => _starters;

  void _onNext(OnboardingNextPressed event, Emitter<OnboardingState> emit) {
    if (state.step == OnboardingStep.source &&
        state.sourceName.trim().isEmpty) {
      emit(state.copyWith(sourceNameMissing: true));
      return;
    }
    if (state.isLastStep) return;
    emit(state.copyWith(step: OnboardingStep.values[state.step.index + 1]));
  }

  void _onBack(OnboardingBackPressed event, Emitter<OnboardingState> emit) {
    if (state.step.index == 0) return;
    emit(
      state.copyWith(
        step: OnboardingStep.values[state.step.index - 1],
        status: OnboardingStatus.idle,
        error: null,
      ),
    );
  }

  Future<void> _onFinished(
    OnboardingFinished event,
    Emitter<OnboardingState> emit,
  ) async {
    if (state.status == OnboardingStatus.saving) return;
    if (state.sourceName.trim().isEmpty) {
      emit(
        state.copyWith(step: OnboardingStep.source, sourceNameMissing: true),
      );
      return;
    }
    emit(state.copyWith(status: OnboardingStatus.saving, error: null));
    // Ask for notification permission; without it the reminder stays off.
    bool reminder = state.reminderEnabled;
    if (reminder) {
      try {
        reminder = await _settingsRepo.requestReminderPermission();
      } catch (e, stack) {
        addError(e, stack);
        reminder = false;
      }
    }
    final OnboardingSetup setup = OnboardingSetup(
      currencyCode: state.currencyCode,
      currencySymbol: state.currencySymbol,
      sourceName: state.sourceName,
      sourceType: state.sourceType,
      openingBalance: state.openingBalance,
      // Keep the starter list order, not the toggle order.
      categories: _starters.where(state.categories.contains).toList(),
      reminderEnabled: reminder,
      reminderMinutes: state.reminderMinutes,
    );
    try {
      await _settingsRepo.finishOnboarding(setup);
      emit(state.copyWith(status: OnboardingStatus.success));
    } on DbException catch (error) {
      // Source rules (name, opening balance) send the user back there.
      final bool sourceError =
          error is InvalidNameException ||
          error is DuplicateNameException ||
          error is InvalidAmountException;
      emit(
        state.copyWith(
          status: OnboardingStatus.failure,
          error: error,
          step: sourceError ? OnboardingStep.source : state.step,
        ),
      );
    } catch (e, stack) {
      addError(e, stack);
      emit(state.copyWith(status: OnboardingStatus.failure, error: null));
    }
  }
}
