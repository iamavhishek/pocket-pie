import 'package:material_ui/material_ui.dart';

/// Poppins type scale. Read with `context.text`. Colors come from the theme.
///
/// Size sets the level; weight only separates three roles:
/// - 600: the balance and tab or step titles, one per screen
/// - 500: what to look at next: screen and section titles, amounts, buttons,
///   selected items
/// - 400: everything else, row titles and field labels included
///
/// One size per level:
/// - 48 / 40: the amount being entered / the balance
/// - 28: tab titles
/// - 20: pushed screen, sheet and dialog titles
/// - 18: card and section titles
/// - 16: rows and amounts
/// - 14: controls, fields and supporting text
/// - 12: captions
/// - 10: tab bar labels
///
/// Sizes and weights differ from `design/tokens.css` on purpose.
@immutable
class AppText extends ThemeExtension<AppText> {
  const AppText._(this._color);

  factory AppText(Color color) => AppText._(color);

  final Color _color;

  static const String family = 'Poppins';

  static TextStyle style(
    double size,
    double lineHeight,
    FontWeight weight, {
    double tracking = 0,
    Color? color,
  }) => TextStyle(
    fontFamily: family,
    fontSize: size,
    height: lineHeight / size,
    fontWeight: weight,
    letterSpacing: tracking * size,
    color: color,
  );

  /// 40/48 semibold, tight.
  TextStyle get display =>
      style(40, 48, FontWeight.w600, tracking: -0.02, color: _color);

  /// 48/56 semibold (amount being entered).
  TextStyle get amount =>
      style(48, 56, FontWeight.w600, tracking: -0.02, color: _color);

  /// 28/36 semibold, tight (tab titles).
  TextStyle get h1 =>
      style(28, 36, FontWeight.w600, tracking: -0.02, color: _color);

  /// 24/32 semibold (onboarding step titles).
  TextStyle get h2Bold =>
      style(24, 32, FontWeight.w600, tracking: -0.01, color: _color);

  /// 24/32 regular (keypad digits).
  TextStyle get key => style(24, 32, FontWeight.w400, color: _color);

  /// 20/28 medium (pushed screen, sheet and dialog titles).
  TextStyle get h2 =>
      style(20, 28, FontWeight.w500, tracking: -0.01, color: _color);

  /// 18/24 medium (card and section titles).
  TextStyle get h3 =>
      style(18, 24, FontWeight.w500, tracking: -0.01, color: _color);

  /// 16/24 medium (amounts and other values).
  TextStyle get h4 => style(16, 24, FontWeight.w500, color: _color);

  TextStyle get body => style(16, 24, FontWeight.w400, color: _color);

  /// 16/24 regular (row titles).
  TextStyle get bodyMedium => style(16, 24, FontWeight.w400, color: _color);

  /// 14/20 regular (row subtitles, messages).
  TextStyle get bodySm => style(14, 20, FontWeight.w400, color: _color);

  /// 14/16 regular (field labels, pills).
  TextStyle get label => style(14, 16, FontWeight.w400, color: _color);

  /// 14/16 medium (buttons, selected segments).
  TextStyle get labelStrong => style(14, 16, FontWeight.w500, color: _color);

  /// 12/16 regular (notes).
  TextStyle get caption => style(12, 16, FontWeight.w400, color: _color);

  /// 10/14 regular (tab bar labels only).
  TextStyle get navLabel => style(10, 14, FontWeight.w400, color: _color);

  /// 12/16 regular (chips, field errors).
  TextStyle get captionMedium => style(12, 16, FontWeight.w400, color: _color);

  /// 12/16 medium (selected chips, badges).
  TextStyle get captionStrong => style(12, 16, FontWeight.w500, color: _color);

  /// 12/16 medium, wide tracking, for uppercase section labels.
  TextStyle get overline =>
      style(12, 16, FontWeight.w500, tracking: 0.06, color: _color);

  @override
  AppText copyWith() => this;

  @override
  AppText lerp(ThemeExtension<AppText>? other, double t) {
    if (other is! AppText) return this;
    return t < 0.5 ? this : other;
  }
}
