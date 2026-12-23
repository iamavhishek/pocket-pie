import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/icon_tile.dart';

/// Centered icon, title, message and optional action, 16 apart.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.tone,
    this.action,
  });

  final AppGlyph icon;
  final String title;
  final String message;
  final Tone? tone;
  final Widget? action;

  static const double _maxMessageWidth = 280;

  /// Narrowest width that keeps the message at the same number of lines, so
  /// they are about equally long and no single word is left on the last one.
  /// The minimum height is for parents that size by intrinsic height, which
  /// ignores the width limit.
  BoxConstraints _balanced(BuildContext context, TextStyle style) {
    final double max = math.min(
      _maxMessageWidth,
      MediaQuery.sizeOf(context).width - AppSpace.s3 * 2,
    );
    final TextPainter painter = TextPainter(
      text: TextSpan(
        text: message,
        style: DefaultTextStyle.of(context).style.merge(style),
      ),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout(maxWidth: max);
    final int lines = painter.computeLineMetrics().length;
    double low = max / 2;
    double high = max;
    while (high - low > 1) {
      final double mid = (low + high) / 2;
      painter.layout(maxWidth: mid);
      if (painter.computeLineMetrics().length > lines) {
        low = mid;
      } else {
        high = mid;
      }
    }
    final double width = high.ceilToDouble();
    painter.layout(maxWidth: width);
    final double height = painter.height;
    painter.dispose();
    return BoxConstraints(maxWidth: width, minHeight: height);
  }

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final TextStyle messageStyle = context.text.bodySm.copyWith(
      color: c.textSecondary,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.s3,
        vertical: AppSpace.s3,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          IconTile(icon: icon, tone: tone ?? c.brandTone, size: 72),
          const SizedBox(height: AppSpace.s2),
          Text(title, textAlign: TextAlign.center, style: context.text.h3),
          const SizedBox(height: AppSpace.s1),
          ConstrainedBox(
            constraints: _balanced(context, messageStyle),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: messageStyle,
            ),
          ),
          if (action != null) ...<Widget>[
            const SizedBox(height: AppSpace.s2),
            action!,
          ],
        ],
      ),
    );
  }
}

/// Full-area error with a Retry button.
class ErrorState extends StatelessWidget {
  const ErrorState({super.key, required this.onRetry, this.message});

  final VoidCallback onRetry;
  final String? message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: EmptyState(
        icon: AppGlyphs.alert,
        tone: context.colors.dangerTone,
        title: 'Something went wrong',
        message: message ?? "We couldn't load this. Try again.",
        action: AppButton(
          label: 'Retry',
          variant: AppButtonVariant.tonal,
          expand: false,
          onPressed: onRetry,
        ),
      ),
    );
  }
}
