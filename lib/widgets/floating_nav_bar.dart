import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/widgets/app_icon.dart';
import 'package:expense_manager_final/widgets/sliding_pill.dart';

typedef NavItem = ({String label, AppGlyph icon});

/// Sizes measured from the reference screenshot the user picked. They are
/// off the 8 grid on purpose.
abstract final class _Nav {
  static const double margin = 12;

  /// Between the bar and the Add button.
  static const double gap = 17;

  /// Between the outline and the selected pill.
  static const double inset = 5;

  static const double icon = 23;

  /// Between the icon box and the label.
  static const double labelGap = 1;
}

/// Floating pill tab bar with an outline, and a round [NavAddButton] beside
/// it. A soft pill slides to the active item, which gets the brand
/// color and a solid icon.
class FloatingNavBar extends StatelessWidget {
  const FloatingNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    required this.onAdd,
  });

  final List<NavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(_Nav.margin, 0, _Nav.margin, 12),
      // The bar has a fixed height; very large text would not fit.
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.3,
        child: Row(
          spacing: _Nav.gap,
          children: <Widget>[
            Expanded(
              child: Container(
                height: AppSize.navBar,
                padding: const EdgeInsets.all(_Nav.inset),
                decoration: ShapeDecoration(
                  color: _barColor(context),
                  shape: StadiumBorder(side: BorderSide(color: c.border)),
                ),
                child: SlidingPill(
                  index: currentIndex,
                  count: items.length,
                  color: dark ? c.bgSurface : c.bgSubtle,
                  child: Row(
                    children: <Widget>[
                      for (int i = 0; i < items.length; i++)
                        Expanded(
                          child: _NavButton(
                            item: items[i],
                            selected: i == currentIndex,
                            onTap: () => onTap(i),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            NavAddButton(onPressed: onAdd),
          ],
        ),
      ),
    );
  }
}

Color _barColor(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark
    ? context.colors.bgPage
    : context.colors.bgSurface;

/// Main action beside the tabs: a round outlined button, as high as the bar.
class NavAddButton extends StatelessWidget {
  const NavAddButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return Tooltip(
      message: 'Add transaction',
      preferBelow: false,
      verticalOffset: AppSize.navBar / 2 + AppSpace.s1,
      excludeFromSemantics: true,
      child: Semantics(
        button: true,
        label: 'Add transaction',
        excludeSemantics: true,
        onTap: onPressed,
        child: Material(
          color: _barColor(context),
          shape: CircleBorder(side: BorderSide(color: c.border)),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            child: SizedBox.square(
              dimension: AppSize.navBar,
              child: _NavContent(
                icon: AppGlyphs.addTile,
                label: 'Add',
                color: c.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final NavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final Color fg = selected ? c.brand : c.textPrimary;
    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      excludeSemantics: true,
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
            builder: (BuildContext context, Color? animated, Widget? child) =>
                _NavContent(
                  icon: item.icon,
                  label: item.label,
                  color: animated ?? fg,
                  filled: selected,
                ),
          ),
        ),
      ),
    );
  }
}

/// Icon (outline, or solid when [filled]) over a one-line label.
class _NavContent extends StatelessWidget {
  const _NavContent({
    required this.icon,
    required this.label,
    required this.color,
    this.filled = false,
  });

  final AppGlyph icon;
  final String label;
  final Color color;
  final bool filled;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      AppIcon(icon, size: _Nav.icon, color: color, filled: filled),
      const SizedBox(height: _Nav.labelGap),
      FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          label,
          maxLines: 1,
          style: context.text.navLabel.copyWith(color: color),
        ),
      ),
      // Lifts icon and label half a pixel, as in the reference.
      const SizedBox(height: 1),
    ],
  );
}
