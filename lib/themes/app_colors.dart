import 'package:material_ui/material_ui.dart';

/// Foreground and background for an icon tile or chart slice.
typedef Tone = ({Color fg, Color bg});

/// Semantic colors from `design/tokens.css`. Read with `context.colors`.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.textPrimary,
    required this.textSecondary,
    required this.textDisabled,
    required this.bgPage,
    required this.bgSubtle,
    required this.bgSurface,
    required this.border,
    required this.borderStrong,
    required this.borderInput,
    required this.brand,
    required this.brandSubtle,
    required this.onBrand,
    required this.brandOnInverse,
    required this.success,
    required this.successSubtle,
    required this.warning,
    required this.warningSubtle,
    required this.danger,
    required this.dangerSubtle,
    required this.purple,
    required this.purpleSubtle,
    required this.teal,
    required this.tealSubtle,
    required this.pink,
    required this.pinkSubtle,
    required this.heroBase,
    required this.heroGlowTop,
    required this.heroGlowBottom,
    required this.shadowSm,
    required this.shadowMd,
    required this.shadowLg,
  });

  final Color textPrimary;
  final Color textSecondary;
  final Color textDisabled;
  final Color bgPage;
  final Color bgSubtle;
  final Color bgSurface;
  final Color border;
  final Color borderStrong;
  final Color borderInput;
  final Color brand;
  final Color brandSubtle;
  final Color onBrand;

  /// Links on ink surfaces (snackbar action).
  final Color brandOnInverse;
  final Color success;
  final Color successSubtle;
  final Color warning;
  final Color warningSubtle;
  final Color danger;
  final Color dangerSubtle;
  final Color purple;
  final Color purpleSubtle;
  final Color teal;
  final Color tealSubtle;
  final Color pink;
  final Color pinkSubtle;

  /// Dark hero card: base fill plus two radial glows.
  final Color heroBase;
  final Color heroGlowTop;
  final Color heroGlowBottom;

  /// Empty in dark, where lighter surfaces show depth instead.
  final List<BoxShadow> shadowSm;
  final List<BoxShadow> shadowMd;
  final List<BoxShadow> shadowLg;

  /// Inverse surface (snackbar, selected pills): ink in light, near-white in
  /// dark.
  Color get inverse => textPrimary;
  Color get onInverse => bgSurface;

  /// Press tint for a control whose text and icons are [foreground]. Pass
  /// the control's own foreground on filled controls, or the tint is lost.
  Color pressOn(Color foreground) => foreground.withValues(
    alpha: foreground.computeLuminance() > 0.5 ? 0.1 : 0.07,
  );

  /// Category palette by DB `color` index: 0 indigo, 1 purple, 2 amber,
  /// 3 teal, 4 pink, 5 gray.
  Tone category(int index) => switch (index) {
    0 => (fg: brand, bg: brandSubtle),
    1 => (fg: purple, bg: purpleSubtle),
    2 => (fg: warning, bg: warningSubtle),
    3 => (fg: teal, bg: tealSubtle),
    4 => (fg: pink, bg: pinkSubtle),
    _ => (fg: textSecondary, bg: bgSubtle),
  };

  int get categoryCount => 6;

  Tone get brandTone => (fg: brand, bg: brandSubtle);
  Tone get successTone => (fg: success, bg: successSubtle);
  Tone get dangerTone => (fg: danger, bg: dangerSubtle);

  /// Behind sheets and dialogs.
  static const Color scrim = Color(0x7A0A0A0B);

  Tone get neutral => (fg: textSecondary, bg: bgSubtle);

  static const AppColors light = AppColors(
    textPrimary: Color(0xFF0A0A0B),
    textSecondary: Color(0xFF5B5B66),
    textDisabled: Color(0xFFA1A1AA),
    bgPage: Color(0xFFF4F4F6),
    bgSubtle: Color(0xFFEBEBEF),
    bgSurface: Color(0xFFFFFFFF),
    border: Color(0xFFE7E7EA),
    borderStrong: Color(0xFF8A8A94),
    borderInput: Color(0xFFD4D4DA),
    brand: Color(0xFF4F46E5),
    brandSubtle: Color(0xFFEEEEFF),
    onBrand: Color(0xFFFFFFFF),
    brandOnInverse: Color(0xFFA5B4FC),
    success: Color(0xFF15803D),
    successSubtle: Color(0xFFE3F7EA),
    warning: Color(0xFFB45309),
    warningSubtle: Color(0xFFFDF1DC),
    danger: Color(0xFFB91C1C),
    dangerSubtle: Color(0xFFFDE8E8),
    purple: Color(0xFF9333EA),
    purpleSubtle: Color(0xFFF4E8FF),
    teal: Color(0xFF0F766E),
    tealSubtle: Color(0xFFDDF6F2),
    pink: Color(0xFFDB2777),
    pinkSubtle: Color(0xFFFDE7F1),
    heroBase: Color(0xFF111113),
    heroGlowTop: Color(0x8C6366F1),
    heroGlowBottom: Color(0x40EC4899),
    shadowSm: <BoxShadow>[
      BoxShadow(color: Color(0x0A101018), offset: Offset(0, 1), blurRadius: 2),
    ],
    shadowMd: <BoxShadow>[
      BoxShadow(color: Color(0x14101018), offset: Offset(0, 4), blurRadius: 16),
    ],
    shadowLg: <BoxShadow>[
      BoxShadow(
        color: Color(0x1F101018),
        offset: Offset(0, 8),
        blurRadius: 20,
        spreadRadius: -6,
      ),
    ],
  );

  static const AppColors dark = AppColors(
    textPrimary: Color(0xFFF4F4F5),
    textSecondary: Color(0xFFA1A1AA),
    textDisabled: Color(0xFF52525B),
    bgPage: Color(0xFF0A0A0B),
    bgSubtle: Color(0xFF1F1F24),
    bgSurface: Color(0xFF151518),
    border: Color(0xFF26262B),
    borderStrong: Color(0xFF71717A),
    borderInput: Color(0xFF3A3A42),
    brand: Color(0xFF818CF8),
    brandSubtle: Color(0xFF23234A),
    onBrand: Color(0xFF0A0A0B),
    brandOnInverse: Color(0xFF4338CA),
    success: Color(0xFF4ADE80),
    successSubtle: Color(0xFF12301E),
    warning: Color(0xFFFBBF24),
    warningSubtle: Color(0xFF33260A),
    danger: Color(0xFFF87171),
    dangerSubtle: Color(0xFF3A1414),
    purple: Color(0xFFC084FC),
    purpleSubtle: Color(0xFF2C1840),
    teal: Color(0xFF2DD4BF),
    tealSubtle: Color(0xFF0E2E2A),
    pink: Color(0xFFF472B6),
    pinkSubtle: Color(0xFF3A1428),
    heroBase: Color(0xFF1C1C21),
    heroGlowTop: Color(0x73818CF8),
    heroGlowBottom: Color(0x33F472B6),
    shadowSm: <BoxShadow>[],
    shadowMd: <BoxShadow>[],
    shadowLg: <BoxShadow>[],
  );

  @override
  AppColors copyWith() => this;

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return t < 0.5 ? this : other;
  }
}
