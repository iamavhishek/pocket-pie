import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/widgets/app_button.dart';

/// Root tab title: big h1 with optional eyebrow and trailing widget. At
/// least 56 high, 8 below the status bar.
class RootHeader extends StatelessWidget {
  const RootHeader({
    super.key,
    required this.title,
    this.eyebrow,
    this.trailing,
  });

  final String title;
  final String? eyebrow;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        minHeight: AppSize.appBar + AppSpace.s1,
      ),
      padding: const EdgeInsets.fromLTRB(
        AppSpace.s2,
        AppSpace.s1,
        AppSpace.s2,
        0,
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                if (eyebrow != null)
                  Text(
                    eyebrow!,
                    style: context.text.bodySm.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                Semantics(
                  header: true,
                  child: Text(title, style: context.text.h1),
                ),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// Pushed screen app bar, 56 high: back (or close), title, optional
/// action.
class PushHeader extends StatelessWidget {
  const PushHeader({
    super.key,
    required this.title,
    this.action,
    this.onBack,
    this.close = false,
  });

  final String title;
  final Widget? action;
  final VoidCallback? onBack;

  /// Shows a cross instead of the back arrow.
  final bool close;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpace.s1,
        AppSpace.s1,
        // Text links are pulled 8 towards the edge.
        action is AppLink ? AppSpace.s1 : AppSpace.s2,
        0,
      ),
      child: SizedBox(
        height: AppSize.appBar,
        child: Row(
          children: <Widget>[
            AppIconButton(
              icon: close ? AppGlyphs.close : AppGlyphs.back,
              tooltip: close ? 'Close' : 'Back',
              onPressed: onBack ?? () => context.pop(),
            ),
            const SizedBox(width: AppSpace.s1),
            Expanded(
              child: Semantics(
                header: true,
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.h2,
                ),
              ),
            ),
            ?action,
          ],
        ),
      ),
    );
  }
}

/// Bottom bar with the main action: hairline on top, 16 padding.
class StickyFoot extends StatelessWidget {
  const StickyFoot({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpace.s2),
    decoration: BoxDecoration(
      border: Border(top: BorderSide(color: context.colors.border)),
    ),
    child: child,
  );
}

/// Keeps [header] in place above the scrolling [child]. A hairline shows
/// under it once content has scrolled beneath.
class PinnedHeader extends StatefulWidget {
  const PinnedHeader({super.key, required this.header, required this.child});

  final Widget header;
  final Widget child;

  @override
  State<PinnedHeader> createState() => _PinnedHeaderState();
}

class _PinnedHeaderState extends State<PinnedHeader> {
  bool _scrolled = false;

  void _update(ScrollMetrics m) {
    if (m.axis != Axis.vertical) return;
    final bool scrolled = m.pixels > 0;
    if (scrolled != _scrolled) setState(() => _scrolled = scrolled);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        AnimatedContainer(
          duration: AppDuration.fast,
          padding: const EdgeInsets.only(bottom: AppSpace.half),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: _scrolled ? context.colors.border : Colors.transparent,
              ),
            ),
          ),
          child: widget.header,
        ),
        Expanded(
          child: NotificationListener<ScrollMetricsNotification>(
            onNotification: (ScrollMetricsNotification n) {
              _update(n.metrics);
              return false;
            },
            child: NotificationListener<ScrollUpdateNotification>(
              onNotification: (ScrollUpdateNotification n) {
                _update(n.metrics);
                return false;
              },
              child: widget.child,
            ),
          ),
        ),
      ],
    );
  }
}
