import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/app_lock/app_lock_repo.dart';

part 'pin_entry_bloc.freezed.dart';
part 'pin_entry_event.dart';
part 'pin_entry_state.dart';

/// PIN screens in App lock settings: create a PIN (enter + confirm),
/// or check the current one. [PinEntryState.result] is set when done.
class PinEntryBloc extends Bloc<PinEntryEvent, PinEntryState> {
  PinEntryBloc({required this._repo, required PinEntryMode mode})
    : super(
        PinEntryState(
          mode: mode,
          step: mode == PinEntryMode.verify
              ? PinEntryStep.current
              : PinEntryStep.enter,
        ),
      ) {
    on<PinEntryDigitPressed>(_onDigit);
    on<PinEntryDeletePressed>(_onDelete);
  }

  final AppLockRepo _repo;

  static const int pinLength = 4;

  Future<void> _onDigit(
    PinEntryDigitPressed e,
    Emitter<PinEntryState> emit,
  ) async {
    if (state.result != null || state.digits.length >= pinLength) return;
    final String digits = state.digits + e.digit;
    emit(state.copyWith(digits: digits, error: null));
    if (digits.length < pinLength) return;
    switch (state.step) {
      case PinEntryStep.current:
        if (await _repo.verifyPin(digits)) {
          emit(state.copyWith(result: digits));
        } else {
          emit(state.copyWith(digits: '', error: PinEntryError.wrong));
        }
      case PinEntryStep.enter:
        emit(
          state.copyWith(step: PinEntryStep.confirm, first: digits, digits: ''),
        );
      case PinEntryStep.confirm:
        if (digits == state.first) {
          emit(state.copyWith(result: digits));
        } else {
          emit(
            state.copyWith(
              step: PinEntryStep.enter,
              first: null,
              digits: '',
              error: PinEntryError.mismatch,
            ),
          );
        }
    }
  }

  void _onDelete(PinEntryDeletePressed e, Emitter<PinEntryState> emit) {
    if (state.digits.isEmpty) return;
    emit(
      state.copyWith(
        digits: state.digits.substring(0, state.digits.length - 1),
        error: null,
      ),
    );
  }
}
