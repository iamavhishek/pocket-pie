import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/widgets/app_icon.dart';

/// Rounded-square icon on a tinted background (category, source).
class IconTile extends StatelessWidget {
  const IconTile({
    super.key,
    required this.icon,
    required this.tone,
    this.size = 40,
    this.round = false,
  });

  final AppGlyph icon;
  final Tone tone;

  /// 40 in lists, 36 in one-line rows and chips, 64 on detail screens,
  /// 72 for empty states, 32 in floating chips.
  final double size;

  /// Circle instead of a rounded square.
  final bool round;

  @override
  Widget build(BuildContext context) {
    final double radius = size >= 96
        ? AppRadius.sheet
        : (size >= 64
              ? AppRadius.lg
              : (size > 40 ? AppRadius.md : AppSpace.tight));
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: tone.bg,
        borderRadius: BorderRadius.circular(round ? AppRadius.full : radius),
      ),
      child: AppIcon(
        icon,
        color: tone.fg,
        size: size >= 96
            ? 40
            : (size >= 72 ? 32 : (size <= 32 ? 16 : (size <= 40 ? 20 : 24))),
      ),
    );
  }
}
