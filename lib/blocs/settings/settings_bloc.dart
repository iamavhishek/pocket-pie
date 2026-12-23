import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/settings/settings_repo.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/tables.dart';

part 'settings_bloc.freezed.dart';
part 'settings_event.dart';
part 'settings_state.dart';

/// App preferences (query). App-wide: theme, currency and whether
/// onboarding is done drive MaterialApp and routing.
class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc({required this._repo}) : super(const SettingsState()) {
    on<SettingsFetched>(_onFetched);
  }

  final SettingsRepo _repo;

  Future<void> _onFetched(
    SettingsFetched event,
    Emitter<SettingsState> emit,
  ) async {
    emit(state.copyWith(status: SettingsStatus.loading, error: null));
    try {
      final SettingsEntry settings = await _repo.fetch();
      emit(state.copyWith(status: SettingsStatus.loaded, settings: settings));
    } catch (e, stack) {
      addError(e, stack);
      emit(state.copyWith(status: SettingsStatus.failure, error: e));
    }
  }
}
