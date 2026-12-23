part of 'pin_entry_bloc.dart';

@freezed
sealed class PinEntryEvent with _$PinEntryEvent {
  const factory PinEntryEvent.digitPressed(String digit) = PinEntryDigitPressed;

  const factory PinEntryEvent.deletePressed() = PinEntryDeletePressed;
}
