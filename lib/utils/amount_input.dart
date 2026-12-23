import 'package:flutter/services.dart';

/// Keypad input for money amounts, kept as text ("12.4") until saved as
/// minor units (1240).
abstract final class AmountKey {
  static const String dot = '.';
  static const String backspace = 'backspace';
}

/// Most digits allowed before the decimal point.
const int maxWholeDigits = 9;

/// Returns [current] after pressing [key]: a digit `0`–`9`,
/// [AmountKey.dot] or [AmountKey.backspace]. At most two decimals.
String applyAmountKey(String current, String key) {
  if (key == AmountKey.backspace) {
    return current.isEmpty ? current : current.substring(0, current.length - 1);
  }
  if (key == AmountKey.dot) {
    if (current.contains('.')) return current;
    return current.isEmpty ? '0.' : '$current.';
  }
  if (key.length != 1 || !'0123456789'.contains(key)) {
    throw ArgumentError.value(key, 'key', 'Expected a digit, dot or backspace');
  }
  final int dot = current.indexOf('.');
  if (dot >= 0) {
    return current.length - dot - 1 >= 2 ? current : '$current$key';
  }
  if (current == '0') return key;
  return current.length >= maxWholeDigits ? current : '$current$key';
}

/// "12.4" → 1240, "12." → 1200, "" → 0.
int parseAmountMinor(String text) {
  if (text.isEmpty) return 0;
  final List<String> parts = text.split('.');
  final int whole = parts[0].isEmpty ? 0 : int.parse(parts[0]);
  final String frac = parts.length > 1 ? parts[1].padRight(2, '0') : '00';
  return whole * 100 + int.parse(frac.substring(0, 2));
}

/// 1240 → "12.40", 1200 → "12", 0 → "".
String minorToAmountInput(int minor) {
  if (minor <= 0) return '';
  final int cents = minor % 100;
  final int whole = minor ~/ 100;
  return cents == 0 ? '$whole' : '$whole.${cents.toString().padLeft(2, '0')}';
}

/// Text field formatter for the Add/Edit amount field: normalises a
/// comma decimal separator to a dot, drops any other non-digit character
/// and applies the [applyAmountKey] rules (one dot, two decimals,
/// [maxWholeDigits] whole digits, no leading zeros).
class AmountEntryFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = '';
    final String typed = newValue.text.replaceAll(',', '.');
    for (final int rune in typed.runes) {
      final String ch = String.fromCharCode(rune);
      if (!'0123456789.'.contains(ch)) continue;
      text = applyAmountKey(text, ch);
    }
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

/// Text field formatter for amounts: digits with at most one dot, two
/// decimals and [maxWholeDigits] whole digits.
class AmountInputFormatter extends TextInputFormatter {
  static final RegExp _valid = RegExp(
    '^\\d{0,$maxWholeDigits}(\\.\\d{0,2})?\$',
  );

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) => _valid.hasMatch(newValue.text) ? newValue : oldValue;
}
