import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/app_lock/app_lock_models.dart';
import 'package:expense_manager_final/repositories/app_lock/app_lock_repo.dart';

part 'app_lock_settings_bloc.freezed.dart';
part 'app_lock_settings_event.dart';
part 'app_lock_settings_state.dart';

/// App lock settings screen: reads the config and saves changes. After a
/// save, the screen tells AppLockBloc to refresh.
class AppLockSettingsBloc
    extends Bloc<AppLockSettingsEvent, AppLockSettingsState> {
  AppLockSettingsBloc({required this._repo})
    : super(const AppLockSettingsState()) {
    on<AppLockSettingsFetched>(
      (AppLockSettingsFetched e, Emitter<AppLockSettingsState> emit) =>
          _load(emit),
    );
    on<AppLockSettingsEnabled>(
      (AppLockSettingsEnabled e, Emitter<AppLockSettingsState> emit) =>
          _save(emit, AppLockSettingsAction.enabled, () => _repo.enable(e.pin)),
    );
    on<AppLockSettingsDisabled>(
      (AppLockSettingsDisabled e, Emitter<AppLockSettingsState> emit) =>
          _save(emit, AppLockSettingsAction.disabled, _repo.disable),
    );
    on<AppLockSettingsBiometricChanged>(
      (AppLockSettingsBiometricChanged e, Emitter<AppLockSettingsState> emit) =>
          _save(
            emit,
            AppLockSettingsAction.changed,
            () => _repo.setBiometric(e.enabled),
          ),
    );
    on<AppLockSettingsLockAfterChanged>(
      (AppLockSettingsLockAfterChanged e, Emitter<AppLockSettingsState> emit) =>
          _save(
            emit,
            AppLockSettingsAction.changed,
            () => _repo.setLockAfter(e.seconds),
          ),
    );
    on<AppLockSettingsPinChanged>(
      (AppLockSettingsPinChanged e, Emitter<AppLockSettingsState> emit) =>
          _save(
            emit,
            AppLockSettingsAction.pinChanged,
            () => _repo.changePin(e.pin),
          ),
    );
  }

  final AppLockRepo _repo;

  Future<void> _load(Emitter<AppLockSettingsState> emit) async {
    try {
      final AppLockConfig config = await _repo.fetchConfig();
      emit(state.copyWith(status: AppLockSettingsStatus.ready, config: config));
    } catch (e, stack) {
      addError(e, stack);
      emit(state.copyWith(status: AppLockSettingsStatus.failure));
    }
  }

  Future<void> _save(
    Emitter<AppLockSettingsState> emit,
    AppLockSettingsAction action,
    Future<void> Function() write,
  ) async {
    emit(state.copyWith(status: AppLockSettingsStatus.saving, action: null));
    try {
      await write();
      final AppLockConfig config = await _repo.fetchConfig();
      emit(
        state.copyWith(
          status: AppLockSettingsStatus.ready,
          config: config,
          action: action,
        ),
      );
    } catch (e, stack) {
      addError(e, stack);
      emit(state.copyWith(status: AppLockSettingsStatus.failure));
    }
  }
}
