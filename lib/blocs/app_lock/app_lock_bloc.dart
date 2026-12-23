import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/app_lock/app_lock_models.dart';
import 'package:expense_manager_final/repositories/app_lock/app_lock_repo.dart';

part 'app_lock_bloc.freezed.dart';
part 'app_lock_event.dart';
part 'app_lock_state.dart';

/// The lock gate (app-wide). Locks on launch and when the app comes back
/// after `lockAfterSeconds` in the background; unlocks with the PIN or
/// biometrics.
class AppLockBloc extends Bloc<AppLockEvent, AppLockState> {
  AppLockBloc({required this._repo, DateTime Function()? now})
    : _now = now ?? DateTime.now,
      super(const AppLockState()) {
    on<AppLockStarted>(_onStarted);
    on<AppLockConfigRefreshed>(_onConfigRefreshed);
    on<AppLockBackgrounded>(_onBackgrounded);
    on<AppLockResumed>(_onResumed);
    on<AppLockDigitPressed>(_onDigit);
    on<AppLockDeletePressed>(_onDelete);
    on<AppLockBiometricRequested>(_onBiometric);
  }

  final AppLockRepo _repo;
  final DateTime Function() _now;
  DateTime? _hiddenAt;

  static const int pinLength = 4;

  Future<void> _onStarted(AppLockStarted e, Emitter<AppLockState> emit) async {
    try {
      final AppLockConfig config = await _repo.fetchConfig();
      emit(
        AppLockState(
          status: config.enabled ? AppLockStatus.locked : AppLockStatus.open,
          config: config,
        ),
      );
    } catch (e, stack) {
      addError(e, stack);
      // Never trap the user behind a lock we can't check.
      emit(const AppLockState(status: AppLockStatus.open));
    }
  }

  /// Settings changed (lock turned on/off, restore, erase). Doesn't lock.
  Future<void> _onConfigRefreshed(
    AppLockConfigRefreshed e,
    Emitter<AppLockState> emit,
  ) async {
    try {
      final AppLockConfig config = await _repo.fetchConfig();
      emit(
        state.copyWith(
          config: config,
          status: config.enabled ? state.status : AppLockStatus.open,
        ),
      );
    } catch (e, stack) {
      addError(e, stack);
    }
  }

  void _onBackgrounded(AppLockBackgrounded e, Emitter<AppLockState> emit) {
    if (state.status == AppLockStatus.open) _hiddenAt = _now();
  }

  void _onResumed(AppLockResumed e, Emitter<AppLockState> emit) {
    final DateTime? hiddenAt = _hiddenAt;
    _hiddenAt = null;
    final AppLockConfig? config = state.config;
    if (hiddenAt == null || config == null || !config.enabled) return;
    if (state.status != AppLockStatus.open) return;
    final Duration away = _now().difference(hiddenAt);
    if (away.inSeconds >= config.lockAfterSeconds) {
      emit(
        state.copyWith(status: AppLockStatus.locked, digits: '', wrong: false),
      );
    }
  }

  Future<void> _onDigit(
    AppLockDigitPressed e,
    Emitter<AppLockState> emit,
  ) async {
    if (state.status != AppLockStatus.locked) return;
    if (state.digits.length >= pinLength) return;
    final String digits = state.digits + e.digit;
    emit(state.copyWith(digits: digits, wrong: false));
    if (digits.length < pinLength) return;
    if (await _repo.verifyPin(digits)) {
      emit(state.copyWith(status: AppLockStatus.open, digits: ''));
    } else {
      emit(
        state.copyWith(digits: '', wrong: true, attempts: state.attempts + 1),
      );
    }
  }

  void _onDelete(AppLockDeletePressed e, Emitter<AppLockState> emit) {
    if (state.digits.isEmpty) return;
    emit(
      state.copyWith(
        digits: state.digits.substring(0, state.digits.length - 1),
        wrong: false,
      ),
    );
  }

  Future<void> _onBiometric(
    AppLockBiometricRequested e,
    Emitter<AppLockState> emit,
  ) async {
    final AppLockConfig? config = state.config;
    if (state.status != AppLockStatus.locked || config == null) return;
    if (!config.biometric) return;
    if (await _repo.authenticateBiometric()) {
      emit(state.copyWith(status: AppLockStatus.open, digits: ''));
    }
  }
}
