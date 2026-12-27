import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/widgets/app_icon.dart';
import 'package:expense_manager_final/widgets/icon_tile.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/widgets/sliding_pill.dart';

/// One segment of [AppSegmented].
typedef Segment<T> = ({
  T value,
  String label,
  AppGlyph? icon,
  SegmentAccent accent,
});

/// Icon color of a selected segment.
enum SegmentAccent { brand, danger, success }

/// Track with 40-high segments; the selected one is a raised surface.
class AppSegmented<T> extends StatelessWidget {
  const AppSegmented({
    super.key,
    required this.segments,
    required this.selected,
    required this.onChanged,
  });

  final List<Segment<T>> segments;
  final T selected;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final int index = segments.indexWhere(
      (Segment<T> s) => s.value == selected,
    );
    return Container(
      padding: const EdgeInsets.all(AppSpace.half),
      decoration: BoxDecoration(
        color: c.bgSubtle,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: SlidingPill(
        index: index,
        count: segments.length,
        color: c.bgSurface,
        shadow: c.shadowSm,
        gap: AppSpace.half,
        child: Row(
          spacing: AppSpace.half,
          children: <Widget>[
            for (final Segment<T> s in segments)
              Expanded(
                child: _SegmentButton(
                  label: s.label,
                  icon: s.icon,
                  accent: switch (s.accent) {
                    SegmentAccent.brand => c.brand,
                    SegmentAccent.danger => c.danger,
                    SegmentAccent.success => c.success,
                  },
                  selected: s.value == selected,
                  onTap: () => onChanged(s.value),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.label,
    required this.icon,
    required this.accent,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final AppGlyph? icon;
  final Color accent;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final Color fg = selected ? c.textPrimary : c.textSecondary;
    return Semantics(
      button: true,
      selected: selected,
      child: SizedBox(
        height: AppSize.pill,
        child: Material(
          type: MaterialType.transparency,
          shape: const StadiumBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: TweenAnimationBuilder<Color?>(
              tween: ColorTween(end: fg),
              duration: AppDuration.base,
              curve: Curves.easeOutCubic,
              builder: (BuildContext context, Color? animated, Widget? child) {
                final Color color = animated ?? fg;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    if (icon != null) ...<Widget>[
                      AppIcon(
                        icon!,
                        size: 16,
                        color: selected ? accent : color,
                      ),
                      const SizedBox(width: AppSpace.s1),
                    ],
                    Flexible(
                      child: Text(
                        label,
                        overflow: TextOverflow.ellipsis,
                        style: context.text.labelStrong.copyWith(color: color),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// 40-high pill. Selected = ink fill. Used for filters and toggles.
class PillChip extends StatelessWidget {
  const PillChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
    this.showCheck = false,
    this.trailing,
    this.expand = false,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final AppGlyph? icon;

  /// Shows a check when selected (multi-select toggles).
  final bool showCheck;

  /// Icon after the label (chevron on the month pill).
  final AppGlyph? trailing;

  /// Fills the available width with a centered label (month grid).
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final Color fg = selected
        ? c.onInverse
        : (onTap == null ? c.textDisabled : c.textPrimary);
    final AppGlyph? lead = selected && showCheck ? AppGlyphs.check : icon;
    return Semantics(
      button: true,
      selected: selected,
      child: Padding(
        // Keeps the hit area at 48 for a 40-high pill.
        padding: const EdgeInsets.symmetric(vertical: AppSpace.half),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: selected ? c.inverse : (onTap == null ? null : c.bgSurface),
            borderRadius: BorderRadius.circular(AppRadius.full),
            boxShadow: selected || onTap == null ? null : c.shadowSm,
          ),
          child: Material(
            type: MaterialType.transparency,
            shape: const StadiumBorder(),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              highlightColor: c.pressOn(fg),
              child: SizedBox(
                height: AppSize.pill,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: expand ? 0 : AppSpace.s2,
                  ),
                  child: Row(
                    mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      if (lead != null) ...<Widget>[
                        AppIcon(lead, size: 16, color: fg),
                        const SizedBox(width: AppSpace.s1),
                      ],
                      Text(
                        label,
                        style: context.text.label.copyWith(color: fg),
                      ),
                      if (trailing != null) ...<Widget>[
                        const SizedBox(width: AppSpace.s1),
                        AppIcon(trailing!, size: 16, color: fg),
                      ],
                    ],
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

/// Selectable tile (category, source type, appearance): surface with a
/// small shadow; a 2px ink ring inside when selected.
class ChoiceTile extends StatelessWidget {
  const ChoiceTile({
    super.key,
    required this.selected,
    required this.onTap,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpace.s1),
    this.minHeight = AppSize.chip,
    this.tone,
  });

  final bool selected;
  final VoidCallback onTap;
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double minHeight;

  /// Outline and background when selected; ink on the surface by default.
  final Tone? tone;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final BorderRadius radius = BorderRadius.circular(AppRadius.md);
    return Semantics(
      button: true,
      selected: selected,
      child: AnimatedContainer(
        duration: AppDuration.fast,
        constraints: BoxConstraints(minHeight: minHeight),
        decoration: BoxDecoration(
          color: selected ? tone?.bg ?? c.bgSurface : c.bgSurface,
          borderRadius: radius,
          boxShadow: selected ? null : c.shadowSm,
        ),
        foregroundDecoration: BoxDecoration(
          borderRadius: radius,
          border: Border.all(
            color: (tone?.fg ?? c.textPrimary).withValues(
              alpha: selected ? 1 : 0,
            ),
            width: 2,
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: radius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: padding,
              child: Center(child: child),
            ),
          ),
        ),
      ),
    );
  }
}

/// Tile content of a [ChoiceTile] chip: 36 tile over a caption.
class ChipBody extends StatelessWidget {
  const ChipBody({
    super.key,
    required this.icon,
    required this.tone,
    required this.label,
    required this.selected,
  });

  final AppGlyph icon;
  final Tone tone;
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      IconTile(icon: icon, tone: tone, size: 36),
      const SizedBox(height: AppSpace.half),
      Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: selected
            ? context.text.captionStrong
            : context.text.captionMedium,
      ),
    ],
  );
}

/// Lays [children] out in equal columns, 8 apart, like the design's grids.
class ChoiceGrid extends StatelessWidget {
  const ChoiceGrid({
    super.key,
    required this.columns,
    required this.children,
    this.gap = AppSpace.s1,
  });

  final int columns;
  final double gap;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    spacing: gap,
    children: <Widget>[
      for (int r = 0; r < children.length; r += columns)
        Row(
          spacing: gap,
          children: <Widget>[
            for (int i = r; i < r + columns; i++)
              Expanded(
                child: i < children.length
                    ? children[i]
                    : const SizedBox.shrink(),
              ),
          ],
        ),
    ],
  );
}

/// Radio dot: 2px ring, or a 7px ink ring when checked.
class RadioDot extends StatelessWidget {
  const RadioDot({super.key, required this.checked});

  final bool checked;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return AnimatedContainer(
      duration: AppDuration.fast,
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: checked ? c.textPrimary : c.borderStrong,
          width: checked ? 7 : 2,
        ),
      ),
    );
  }
}
