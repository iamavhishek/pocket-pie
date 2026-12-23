part of 'app_lock_bloc.dart';

/// [checking] until the settings are read; the app stays covered.
enum AppLockStatus { checking, locked, open }

@freezed
abstract class AppLockState with _$AppLockState {
  const factory AppLockState({
    @Default(AppLockStatus.checking) AppLockStatus status,
    AppLockConfig? config,

    /// PIN digits typed so far.
    @Default('') String digits,

    /// The last PIN was wrong.
    @Default(false) bool wrong,
    @Default(0) int attempts,
  }) = _AppLockState;
}
