import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/settings/settings_repo.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/tables.dart';

part 'settings_mutation_bloc.freezed.dart';
part 'settings_mutation_event.dart';
part 'settings_mutation_state.dart';

/// Currency, theme, profile, reminder and erase-all (mutation). On success, refetch
/// SettingsBloc from a BlocListener; after erase, refetch everything.
class SettingsMutationBloc
    extends Bloc<SettingsMutationEvent, SettingsMutationState> {
  SettingsMutationBloc({required this._repo})
    : super(const SettingsMutationState()) {
    on<SettingsMutationCurrencyChanged>(
      (
        SettingsMutationCurrencyChanged e,
        Emitter<SettingsMutationState> emit,
      ) => _run(
        emit,
        SettingsMutationAction.currencyChanged,
        () => _repo.setCurrency(code: e.code, symbol: e.symbol),
      ),
    );
    on<SettingsMutationThemeChanged>(
      (SettingsMutationThemeChanged e, Emitter<SettingsMutationState> emit) =>
          _run(
            emit,
            SettingsMutationAction.themeChanged,
            () => _repo.setTheme(e.theme),
          ),
    );
    on<SettingsMutationProfileChanged>(
      (SettingsMutationProfileChanged e, Emitter<SettingsMutationState> emit) =>
          _run(
            emit,
            SettingsMutationAction.profileChanged,
            () => _repo.setProfile(name: e.name, email: e.email),
          ),
    );
    on<SettingsMutationReminderChanged>((
      SettingsMutationReminderChanged e,
      Emitter<SettingsMutationState> emit,
    ) async {
      if (e.enabled) {
        bool granted;
        try {
          granted = await _repo.requestReminderPermission();
        } catch (err, stack) {
          addError(err, stack);
          granted = false;
        }
        if (!granted) {
          emit(
            const SettingsMutationState(
              status: SettingsMutationStatus.success,
              action: SettingsMutationAction.reminderDenied,
            ),
          );
          return;
        }
      }
      await _run(
        emit,
        SettingsMutationAction.reminderChanged,
        () => _repo.setReminder(enabled: e.enabled, minutes: e.minutes),
      );
    });
    on<SettingsMutationEraseAllRequested>(
      (
        SettingsMutationEraseAllRequested e,
        Emitter<SettingsMutationState> emit,
      ) => _run(emit, SettingsMutationAction.erased, _repo.eraseAll),
    );
    on<SettingsMutationResultCleared>(
      (SettingsMutationResultCleared e, Emitter<SettingsMutationState> emit) =>
          emit(const SettingsMutationState()),
    );
  }

  final SettingsRepo _repo;

  Future<void> _run(
    Emitter<SettingsMutationState> emit,
    SettingsMutationAction action,
    Future<void> Function() write,
  ) async {
    emit(const SettingsMutationState(status: SettingsMutationStatus.saving));
    try {
      await write();
      emit(
        SettingsMutationState(
          status: SettingsMutationStatus.success,
          action: action,
        ),
      );
    } on DbException catch (e) {
      emit(
        SettingsMutationState(status: SettingsMutationStatus.failure, error: e),
      );
    } catch (e, stack) {
      addError(e, stack);
      emit(const SettingsMutationState(status: SettingsMutationStatus.failure));
    }
  }
}
