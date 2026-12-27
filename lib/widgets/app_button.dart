import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/widgets/app_icon.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';

enum AppButtonVariant {
  /// Ink fill: the main action.
  primary,

  /// Indigo fill.
  brand,

  /// Surface with a border.
  secondary,

  /// Subtle gray fill (Cancel).
  tonal,

  /// Red fill (Delete, Erase).
  danger,

  /// Red text on subtle red (delete icon button).
  dangerTonal,

  /// No fill, ink text (plain `.btn`, e.g. "Use Face ID").
  plain,
}

/// 48-high pill button. Disabled when [onPressed] is null.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.expand = true,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppGlyph? icon;

  /// Fill the available width.
  final bool expand;

  /// Shows a spinner and ignores taps.
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final bool enabled = onPressed != null && !loading;
    final (Color bg, Color fg, Color? border) = switch (variant) {
      AppButtonVariant.primary => (c.textPrimary, c.bgSurface, null),
      AppButtonVariant.brand => (c.brand, c.onBrand, null),
      AppButtonVariant.secondary => (c.bgSurface, c.textPrimary, c.borderInput),
      AppButtonVariant.tonal => (c.bgSubtle, c.textPrimary, null),
      AppButtonVariant.danger => (c.danger, c.onBrand, null),
      AppButtonVariant.dangerTonal => (c.dangerSubtle, c.danger, null),
      AppButtonVariant.plain => (Colors.transparent, c.textPrimary, null),
    };
    final Color fill = enabled ? bg : c.bgSubtle;
    final Color ink = enabled ? fg : c.textDisabled;
    final Widget content = loading
        ? SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2, color: ink),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (icon != null) ...<Widget>[
                AppIcon(icon!, size: 16, color: ink),
                if (label.isNotEmpty) const SizedBox(width: AppSpace.s1),
              ],
              if (label.isNotEmpty)
                Flexible(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.labelStrong.copyWith(color: ink),
                  ),
                ),
            ],
          );
    return Semantics(
      button: true,
      enabled: enabled,
      label: label.isEmpty ? null : label,
      child: SizedBox(
        height: AppSize.control,
        width: expand ? double.infinity : null,
        child: Material(
          color: fill,
          shape: StadiumBorder(
            side: border == null || !enabled
                ? BorderSide.none
                : BorderSide(color: border),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: enabled ? onPressed : null,
            highlightColor: c.pressOn(ink),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpace.s3),
              child: Center(widthFactor: 1, child: content),
            ),
          ),
        ),
      ),
    );
  }
}

/// 48×48 circular icon button (back, close, +).
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.tooltip,
    this.filled = false,
    this.color,
    this.iconSize = 24,
  });

  final AppGlyph icon;
  final VoidCallback? onPressed;
  final String tooltip;

  /// Surface circle with a small shadow (as the design's "+" on screens).
  final bool filled;
  final Color? color;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: SizedBox.square(
          dimension: AppSize.control,
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: filled ? c.bgSurface : null,
              boxShadow: filled ? c.shadowSm : null,
            ),
            child: Material(
              type: MaterialType.transparency,
              shape: const CircleBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onPressed,
                child: Center(
                  child: AppIcon(
                    icon,
                    size: iconSize,
                    color: color ?? c.textPrimary,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Text link with a 48×48 minimum hit area ("Skip", "See all").
class AppLink extends StatelessWidget {
  const AppLink({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return Semantics(
      button: true,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: AppSize.control,
            minHeight: AppSize.control,
          ),
          child: Center(
            widthFactor: 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpace.s1),
              child: Text(
                label,
                style: context.text.labelStrong.copyWith(
                  color: onPressed == null ? c.textDisabled : c.brand,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
