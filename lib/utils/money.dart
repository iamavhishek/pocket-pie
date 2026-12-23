/// Money formatting without `intl`. Amounts are minor units (cents).
library;

/// Typographic minus, as in the design ("−$12.40").
const String minusSign = '\u2212';

/// 1248050 → "12,480.50" (no symbol, no sign).
String formatMinorPlain(int minor) {
  final int abs = minor.abs();
  final String whole = _group(abs ~/ 100);
  final String cents = (abs % 100).toString().padLeft(2, '0');
  return '$whole.$cents';
}

/// 1248050 → "$12,480.50"; -1240 → "−$12.40". With [plus], positive
/// amounts get "+" (income).
String formatMoney(int minor, String symbol, {bool plus = false}) {
  final String sign = minor < 0 ? minusSign : (plus && minor > 0 ? '+' : '');
  return '$sign$symbol${formatMinorPlain(minor)}';
}

/// Whole part only: 1248050 → "$12,480" (hero amount; cents drawn
/// separately with [centsPart]).
String wholePart(int minor, String symbol) {
  final String sign = minor < 0 ? minusSign : '';
  return '$sign$symbol${_group(minor.abs() ~/ 100)}';
}

/// ".50"
String centsPart(int minor) =>
    '.${(minor.abs() % 100).toString().padLeft(2, '0')}';

/// Short form for chips: 420000 → "$4,200", 1240 → "$12.40".
String formatMoneyShort(int minor, String symbol, {bool plus = false}) {
  final String sign = minor < 0 ? minusSign : (plus && minor > 0 ? '+' : '');
  final int abs = minor.abs();
  final String body = abs % 100 == 0
      ? _group(abs ~/ 100)
      : formatMinorPlain(abs);
  return '$sign$symbol$body';
}

String _group(int value) {
  final String digits = value.toString();
  final StringBuffer out = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) out.write(',');
    out.write(digits[i]);
  }
  return out.toString();
}
