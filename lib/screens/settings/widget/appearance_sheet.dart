import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';
import 'package:expense_manager_final/widgets/choice_controls.dart';

/// System / Light / Dark cards with small previews. Applies on tap and
/// closes.
Future<void> showAppearanceSheet(
  BuildContext context, {
  required ThemePreference current,
  required ValueChanged<ThemePreference> onChanged,
}) => showAppSheet<void>(
  context,
  builder: (BuildContext context) {
    const List<(ThemePreference, String)> options = <(ThemePreference, String)>[
      (ThemePreference.system, 'System'),
      (ThemePreference.light, 'Light'),
      (ThemePreference.dark, 'Dark'),
    ];
    return SheetScaffold(
      title: 'Appearance',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ChoiceGrid(
            columns: 3,
            children: <Widget>[
              for (final (ThemePreference t, String label) in options)
                ChoiceTile(
                  selected: t == current,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpace.s1,
                    vertical: AppSpace.s2,
                  ),
                  onTap: () {
                    onChanged(t);
                    Navigator.of(context).pop();
                  },
                  child: Column(
                    spacing: AppSpace.s1,
                    children: <Widget>[
                      _Preview(theme: t),
                      Text(
                        label,
                        style: t == current
                            ? context.text.labelStrong
                            : context.text.label,
                      ),
                      RadioDot(checked: t == current),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpace.s2),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpace.s1),
            child: Text(
              "System follows your phone's light or dark setting.",
              style: context.text.bodySm.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  },
);

/// 48×80 miniature screen: three bars on the theme's page color.
class _Preview extends StatelessWidget {
  const _Preview({required this.theme});

  final ThemePreference theme;

  static const Color _light = Color(0xFFF4F4F6);
  static const Color _dark = Color(0xFF0A0A0B);

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final (Color first, Color rest) = switch (theme) {
      ThemePreference.system => (
        const Color(0x807F7F8C),
        const Color(0x807F7F8C),
      ),
      ThemePreference.light => (
        const Color(0xFF111113),
        const Color(0xFFFFFFFF),
      ),
      ThemePreference.dark => (
        const Color(0xFF818CF8),
        const Color(0xFF1F1F24),
      ),
    };
    return Container(
      width: 48,
      height: 80,
      padding: const EdgeInsets.symmetric(vertical: AppSpace.s1, horizontal: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        color: switch (theme) {
          ThemePreference.system => null,
          ThemePreference.light => _light,
          ThemePreference.dark => _dark,
        },
        gradient: theme == ThemePreference.system
            ? const LinearGradient(
                // 45° split through the middle, whatever the shape.
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                transform: _DiagonalSplit(),
                colors: <Color>[_light, _light, _dark, _dark],
                stops: <double>[0, 0.5, 0.5, 1],
              )
            : null,
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: c.border),
      ),
      child: Column(
        spacing: AppSpace.half,
        children: <Widget>[
          for (final Color color in <Color>[first, rest, rest])
            Container(
              height: 8,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
        ],
      ),
    );
  }
}

/// Turns a corner-to-corner gradient into an exact 135° one.
class _DiagonalSplit extends GradientTransform {
  const _DiagonalSplit();

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) =>
      GradientRotation(math.pi / 4 - math.atan2(bounds.height, bounds.width))
          .transform(bounds, textDirection: textDirection);
}
