/// Spacing, radius, sizes and motion from `design/tokens.json` (8-point grid).
abstract final class AppSpace {
  static const double s0 = 0;
  static const double s1 = 8;
  static const double s2 = 16;
  static const double s3 = 24;
  static const double s4 = 32;
  static const double s5 = 40;
  static const double s6 = 48;
  static const double s8 = 64;

  /// Off-grid half step, used only for tight insets (as in the design).
  static const double half = 4;

  /// Off-grid tile corner and gap inside dense cards.
  static const double tight = 12;

  /// Off-grid input vertical padding (design deviation).
  static const double inputY = 14;
}

abstract final class AppRadius {
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;

  /// Bottom sheet top corners.
  static const double sheet = 32;
  static const double full = 999;
}

abstract final class AppSize {
  /// Minimum touch target, fields and buttons.
  static const double control = 48;

  /// Pills and segmented buttons (hit area stays 48).
  static const double pill = 40;
  static const double chip = 72;
  static const double navBar = 59;

  /// Icon-over-label action in the dark balance cards.
  static const double heroAction = 56;

  /// Row with the screen title.
  static const double appBar = 48;
  static const double keypadKey = 56;
  static const double rowTwoLine = 60;
  static const double rowOneLine = 52;
}

abstract final class AppDuration {
  static const Duration fast = Duration(milliseconds: 100);
  static const Duration base = Duration(milliseconds: 200);
  static const Duration slow = Duration(milliseconds: 300);
}
