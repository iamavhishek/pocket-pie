import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/widgets/app_icon.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/widgets/app_button.dart';

/// Opens a bottom sheet with the design's handle and 32 top radius.
Future<T?> showAppSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
}) => showModalBottomSheet<T>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  useRootNavigator: true,
  barrierColor: AppColors.scrim,
  builder: (BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
    child: builder(context),
  ),
);

/// Sheet body: handle, title, content, optional bottom actions. Title and
/// actions stay in place; the content scrolls between them when the
/// keyboard or a small screen leaves too little room.
class SheetScaffold extends StatefulWidget {
  const SheetScaffold({
    super.key,
    required this.title,
    required this.child,
    this.actions,
    this.leading,
    this.trailing,
  });

  final String title;
  final Widget child;

  /// Tile before the title (new category preview).
  final Widget? leading;

  /// Icon button at the end of the title row (delete).
  final Widget? trailing;

  /// Buttons in a row at the bottom (Cancel + main action).
  final List<Widget>? actions;

  @override
  State<SheetScaffold> createState() => _SheetScaffoldState();
}

class _SheetScaffoldState extends State<SheetScaffold> {
  /// Content is hidden above / below the scroll area: shows a hairline.
  bool _above = false;
  bool _below = false;

  bool _onMetrics(ScrollMetrics m) {
    if (m.axis != Axis.vertical) return false;
    final bool above = m.extentBefore > 0;
    final bool below = m.extentAfter > 0;
    if (above != _above || below != _below) {
      setState(() {
        _above = above;
        _below = below;
      });
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final List<Widget>? actions = widget.actions;
    final bool keyboard = MediaQuery.viewInsetsOf(context).bottom > 0;
    Widget line(bool shown) =>
        Container(height: 1, color: shown ? c.border : Colors.transparent);
    return SafeArea(
      top: false,
      minimum: EdgeInsets.only(bottom: keyboard ? AppSpace.s1 : AppSpace.s3),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: AppSpace.s2),
              decoration: BoxDecoration(
                color: c.borderStrong,
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpace.s2,
              0,
              // The icon itself lines up with the fields below.
              widget.trailing == null ? AppSpace.s2 : AppSpace.half,
              AppSpace.s1,
            ),
            child: Row(
              children: <Widget>[
                if (widget.leading != null) ...<Widget>[
                  widget.leading!,
                  const SizedBox(width: AppSpace.s2),
                ],
                Expanded(child: Text(widget.title, style: context.text.h2)),
                ?widget.trailing,
              ],
            ),
          ),
          line(_above),
          Flexible(
            child: NotificationListener<ScrollMetricsNotification>(
              onNotification: (ScrollMetricsNotification n) =>
                  _onMetrics(n.metrics),
              child: NotificationListener<ScrollUpdateNotification>(
                onNotification: (ScrollUpdateNotification n) =>
                    _onMetrics(n.metrics),
                child: SingleChildScrollView(
                  // Padding inside the clip leaves room for card shadows.
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpace.s2,
                    vertical: AppSpace.s1,
                  ),
                  child: widget.child,
                ),
              ),
            ),
          ),
          if (actions != null) ...<Widget>[
            line(_below),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpace.s2,
                AppSpace.s1,
                AppSpace.s2,
                0,
              ),
              child: Row(
                children: <Widget>[
                  for (int i = 0; i < actions.length; i++) ...<Widget>[
                    if (i > 0) const SizedBox(width: AppSpace.s1),
                    Expanded(child: actions[i]),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Cancel + confirm dialog. Returns true when confirmed.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  bool destructive = false,
}) async {
  final bool? result = await showAppDialog<bool>(
    context,
    builder: (BuildContext context) => AppDialog(
      title: title,
      message: message,
      actions: <Widget>[
        AppButton(
          label: 'Cancel',
          variant: AppButtonVariant.tonal,
          onPressed: () => Navigator.of(context).pop(false),
        ),
        AppButton(
          label: confirmLabel,
          variant: destructive
              ? AppButtonVariant.danger
              : AppButtonVariant.primary,
          onPressed: () => Navigator.of(context).pop(true),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// [showDialog] with the design's scrim.
Future<T?> showAppDialog<T>(
  BuildContext context, {
  required WidgetBuilder builder,
}) => showDialog<T>(
  context: context,
  barrierColor: AppColors.scrim,
  builder: builder,
);

/// Dialog layout from the design: title, message, optional body, actions.
class AppDialog extends StatelessWidget {
  const AppDialog({
    super.key,
    required this.title,
    required this.message,
    required this.actions,
    this.body,
  });

  final String title;
  final String message;
  final Widget? body;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return Dialog(
      insetPadding: const EdgeInsets.all(AppSpace.s3),
      child: Padding(
        padding: const EdgeInsets.all(AppSpace.s3),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(title, style: context.text.h2),
            const SizedBox(height: AppSpace.s2),
            Text(
              message,
              style: context.text.bodySm.copyWith(color: c.textSecondary),
            ),
            if (body != null) ...<Widget>[
              const SizedBox(height: AppSpace.s2),
              body!,
            ],
            const SizedBox(height: AppSpace.s2),
            Row(
              children: <Widget>[
                for (int i = 0; i < actions.length; i++) ...<Widget>[
                  if (i > 0) const SizedBox(width: AppSpace.s1),
                  Expanded(child: actions[i]),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Ink snackbar with a check, optional action (Undo). Lasts 4 s.
void showAppSnackBar(
  BuildContext context,
  String message, {
  String? actionLabel,
  VoidCallback? onAction,
  bool error = false,
}) {
  final AppColors c = context.colors;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 4),
        // The scaffold already lifts it above the tab bar.
        margin: const EdgeInsets.all(AppSpace.s2),
        padding: const EdgeInsets.only(left: AppSpace.s2, right: AppSpace.s1),
        content: Row(
          children: <Widget>[
            AppIcon(
              error ? AppGlyphs.alert : AppGlyphs.check,
              size: 16,
              color: c.onInverse,
            ),
            const SizedBox(width: AppSpace.s2),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpace.inputY),
                child: Text(message),
              ),
            ),
          ],
        ),
        action: actionLabel == null
            ? null
            : SnackBarAction(label: actionLabel, onPressed: onAction ?? () {}),
      ),
    );
}
