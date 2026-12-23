import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';

typedef DonutSlice = ({double value, Color color});

/// Ring chart with a center label. Slices get a small gap between them.
class DonutChart extends StatelessWidget {
  const DonutChart({
    super.key,
    required this.slices,
    required this.center,
    required this.semanticsLabel,
    this.size = 120,
  });

  /// Room for text inside the ring.
  static const double centerWidth = 72;

  final List<DonutSlice> slices;
  final Widget center;
  final String semanticsLabel;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel,
      image: true,
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(
          painter: _DonutPainter(slices, context.colors.bgSubtle),
          child: Center(child: center),
        ),
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  _DonutPainter(this.slices, this.track);

  final List<DonutSlice> slices;
  final Color track;

  static const double stroke = 14;

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;
    final Rect ring = rect.deflate(stroke / 2);
    final double radius = ring.width / 2;
    final Paint p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    final double total = slices.fold<double>(
      0,
      (double s, DonutSlice x) => s + x.value,
    );
    if (total <= 0) {
      canvas.drawArc(ring, 0, math.pi * 2, false, p..color = track);
      return;
    }
    // Round caps add 7 at each end; 9 leaves a 4 gap between slices.
    final double inset = slices.length > 1 ? 9 / radius : 0;
    // Tiny slices still get room for a dot; the others shrink to fit.
    final double least = math.min(inset * 2, math.pi * 2 / slices.length);
    final double free = math.pi * 2 - least * slices.length;
    double start = -math.pi / 2;
    for (final DonutSlice s in slices) {
      final double sweep = least + s.value / total * free;
      canvas.drawArc(
        ring,
        start + math.min(inset, sweep / 2),
        math.max(0.001, sweep - inset * 2),
        false,
        p..color = s.color,
      );
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(_DonutPainter old) =>
      old.slices != slices || old.track != track;
}

typedef FlowBar = ({String label, int income, int expense, bool past});

/// Paired in/out bars per month over a 3-line grid. Past months draw faded.
/// Labels follow the system text size.
class CashFlowChart extends StatelessWidget {
  const CashFlowChart({
    super.key,
    required this.bars,
    required this.symbol,
    required this.semanticsLabel,
  });

  final List<FlowBar> bars;
  final String symbol;
  final String semanticsLabel;

  /// Rounds [value] (minor units) up to 1, 2, 2.5 or 5 × 10ⁿ.
  static int niceMax(int value) {
    final double major = math.max(value / 100, 10);
    final double power = math
        .pow(10, (math.log(major) / math.ln10).floor())
        .toDouble();
    for (final double step in const <double>[1, 2, 2.5, 5, 10]) {
      if (major <= step * power * 1.000001) return (step * power * 100).round();
    }
    return (10 * power * 100).round();
  }

  /// "\$5k", "\$2.5k", "\$500", "\$0".
  static String axisLabel(int minor, String symbol) {
    String trim(double v) {
      final String s = v.toStringAsFixed(2);
      return s.replaceFirst(RegExp(r'\.?0+$'), '');
    }

    final double major = minor / 100;
    if (major >= 1000000) return '$symbol${trim(major / 1000000)}M';
    if (major >= 1000) return '$symbol${trim(major / 1000)}k';
    return '$symbol${trim(major)}';
  }

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return Semantics(
      label: semanticsLabel,
      image: true,
      excludeSemantics: true,
      child: SizedBox(
        height: 136,
        width: double.infinity,
        child: CustomPaint(
          painter: _FlowPainter(
            bars: bars,
            symbol: symbol,
            c: c,
            label: context.text.caption.copyWith(color: c.textSecondary),
            current: context.text.captionStrong,
            scaler: MediaQuery.textScalerOf(context),
          ),
        ),
      ),
    );
  }
}

class _FlowPainter extends CustomPainter {
  _FlowPainter({
    required this.bars,
    required this.symbol,
    required this.c,
    required this.label,
    required this.current,
    required this.scaler,
  });

  final List<FlowBar> bars;
  final String symbol;
  final AppColors c;
  final TextStyle label;
  final TextStyle current;
  final TextScaler scaler;

  @override
  void paint(Canvas canvas, Size size) {
    final int max = CashFlowChart.niceMax(
      bars.fold<int>(
        0,
        (int m, FlowBar b) => math.max(m, math.max(b.income, b.expense)),
      ),
    );
    final List<TextPainter> scale = <TextPainter>[
      for (int i = 0; i < 3; i++)
        _text(CashFlowChart.axisLabel(max * (2 - i) ~/ 2, symbol), label),
    ];
    final double line = scale.first.height;
    final double top = line / 2;
    final double base = size.height - line - AppSpace.s1;
    final double axis =
        scale.fold<double>(
          0,
          (double w, TextPainter t) => math.max(w, t.width),
        ) +
        AppSpace.s1;
    final Paint grid = Paint()
      ..color = c.border
      ..strokeWidth = 1;
    for (int i = 0; i < 3; i++) {
      final double y = top + (base - top) / 2 * i;
      for (double x = axis; x < size.width; x += 6) {
        canvas.drawLine(Offset(x, y), Offset(x + 2, y), grid);
      }
      scale[i]
        ..paint(canvas, Offset(0, y - line / 2))
        ..dispose();
    }
    final double column = (size.width - axis) / bars.length;
    final double width = math.min(14, column * 0.32);
    for (int i = 0; i < bars.length; i++) {
      final FlowBar b = bars[i];
      final double center = axis + column * (i + 0.5);
      final double alpha = b.past ? 0.3 : 1;
      void bar(double x, int value, Color color) {
        if (value <= 0) return;
        final double height = math.max(4, value / max * (base - top));
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x, base - height, width, height),
            Radius.circular(width / 2),
          ),
          Paint()..color = color.withValues(alpha: alpha),
        );
      }

      bar(center - width - 1, b.income, c.success);
      bar(center + 1, b.expense, c.danger);
      final TextPainter t = _text(b.label, b.past ? label : current);
      t
        ..paint(canvas, Offset(center - t.width / 2, size.height - line))
        ..dispose();
    }
  }

  TextPainter _text(String s, TextStyle style) => TextPainter(
    text: TextSpan(text: s, style: style),
    textDirection: TextDirection.ltr,
    textScaler: scaler,
  )..layout();

  @override
  bool shouldRepaint(_FlowPainter old) =>
      old.bars != bars ||
      old.symbol != symbol ||
      old.c != c ||
      old.scaler != scaler;
}

/// Colored dot for chart legends.
class LegendDot extends StatelessWidget {
  const LegendDot({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: AppSpace.s1,
    height: AppSpace.s1,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}
