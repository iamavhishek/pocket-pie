import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_tokens.dart';

/// A single selection pill that slides between the items of a row.
///
/// The child lays out equal-width items [gap] apart; the pill sits behind
/// them and aligns to [index] of [count].
class SlidingPill extends StatelessWidget {
  const SlidingPill({
    super.key,
    required this.index,
    required this.count,
    required this.color,
    this.shadow,
    this.gap = 0,
    required this.child,
  });

  final int index;
  final int count;
  final Color color;
  final List<BoxShadow>? shadow;
  final double gap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.passthrough,
      clipBehavior: Clip.none,
      children: <Widget>[
        if (index >= 0)
          Positioned.fill(
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints box) =>
                  AnimatedAlign(
                    duration: AppDuration.base,
                    curve: Curves.easeOutCubic,
                    alignment: AlignmentDirectional(
                      count > 1 ? -1 + 2 * index / (count - 1) : 0,
                      0,
                    ),
                    child: SizedBox(
                      width: (box.maxWidth - gap * (count - 1)) / count,
                      height: box.maxHeight,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(AppRadius.full),
                          boxShadow: shadow,
                        ),
                      ),
                    ),
                  ),
            ),
          ),
        child,
      ],
    );
  }
}
