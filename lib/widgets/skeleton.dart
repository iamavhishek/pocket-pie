import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';

/// Shimmering placeholder block for content that is still loading.
class SkeletonBar extends StatefulWidget {
  const SkeletonBar({
    super.key,
    required this.height,
    this.width,
    this.radius = AppRadius.sm,
  });

  final double height;

  /// Fills the available width when null.
  final double? width;
  final double radius;

  @override
  State<SkeletonBar> createState() => _SkeletonBarState();
}

class _SkeletonBarState extends State<SkeletonBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shimmer = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _shimmer.stop();
    } else if (!_shimmer.isAnimating) {
      _shimmer.repeat();
    }
  }

  @override
  void dispose() {
    _shimmer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    final Color shine = Color.alphaBlend(
      Colors.white.withValues(alpha: dark ? 0.05 : 0.5),
      c.bgSubtle,
    );
    return AnimatedBuilder(
      animation: _shimmer,
      builder: (BuildContext context, Widget? child) {
        // The shine is two bars wide and moves four widths per cycle.
        final double x = 8 * _shimmer.value - 5;
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.radius),
            gradient: LinearGradient(
              begin: Alignment(x, 0),
              end: Alignment(x + 4, 0),
              tileMode: TileMode.repeated,
              colors: <Color>[c.bgSubtle, shine, c.bgSubtle],
            ),
          ),
        );
      },
    );
  }
}

/// Placeholder with the size of a `ListRow`: tile, text, value.
class SkeletonRow extends StatelessWidget {
  const SkeletonRow({
    super.key,
    this.tile = 40,
    this.twoLines = true,
    this.trailing = 64,
  });

  /// Side of the leading tile; 0 for none.
  final double tile;
  final bool twoLines;
  final double trailing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: twoLines ? AppSize.rowTwoLine : AppSize.rowOneLine,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpace.tight),
        child: Row(
          children: <Widget>[
            if (tile > 0) ...<Widget>[
              SkeletonBar(height: tile, width: tile, radius: AppSpace.tight),
              const SizedBox(width: AppSpace.tight),
            ],
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const FractionallySizedBox(
                    widthFactor: 0.6,
                    child: SkeletonBar(height: 16),
                  ),
                  if (twoLines) ...const <Widget>[
                    SizedBox(height: AppSpace.s1),
                    FractionallySizedBox(
                      widthFactor: 0.4,
                      child: SkeletonBar(height: 12),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: AppSpace.s2),
            SkeletonBar(height: 16, width: trailing),
          ],
        ),
      ),
    );
  }
}

/// Body of a pushed screen while its data loads. Same padding as the
/// loaded list, so nothing jumps when the data arrives.
class SkeletonBody extends StatelessWidget {
  const SkeletonBody({
    super.key,
    this.label = 'Loading',
    this.top = AppSpace.s1,
    required this.children,
  });

  /// Read by screen readers in place of the bars.
  final String label;
  final double top;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      child: ExcludeSemantics(
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            AppSpace.s2,
            top,
            AppSpace.s2,
            AppSpace.s4,
          ),
          children: children,
        ),
      ),
    );
  }
}
