import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/app_glyphs.dart';

/// Draws an [AppGlyph]: bold at 16 and below, regular above, filled when
/// [filled].
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.glyph, {
    super.key,
    this.size = 24,
    this.color,
    this.filled = false,
  });

  final AppGlyph glyph;
  final double size;

  /// Defaults to the ambient icon color.
  final Color? color;
  final bool filled;

  @override
  Widget build(BuildContext context) => Icon(
    filled ? glyph.fill : (size <= 16 ? glyph.bold : glyph.regular),
    size: size,
    color: color,
  );
}
