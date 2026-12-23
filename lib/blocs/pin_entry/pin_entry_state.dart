part of 'pin_entry_bloc.dart';

/// [create]: new PIN twice. [verify]: the current PIN once.
enum PinEntryMode { create, verify }

enum PinEntryStep { current, enter, confirm }

enum PinEntryError { wrong, mismatch }

@freezed
abstract class PinEntryState with _$PinEntryState {
  const factory PinEntryState({
    required PinEntryMode mode,
    required PinEntryStep step,
    @Default('') String digits,

    /// The PIN typed at [PinEntryStep.enter], waiting for confirmation.
    String? first,
    PinEntryError? error,

    /// The accepted PIN; the screen pops with it.
    String? result,
  }) = _PinEntryState;
}
