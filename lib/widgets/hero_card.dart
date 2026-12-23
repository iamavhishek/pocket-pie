import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/utils/money.dart';
import 'package:expense_manager_final/widgets/app_icon.dart';

/// White at 72%: labels on a hero card.
const Color heroSoft = Color(0xB8FFFFFF);

/// Dark card with the indigo and pink glows. [children] are 16 apart.
class HeroCard extends StatelessWidget {
  const HeroCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final BorderRadius radius = BorderRadius.circular(AppRadius.lg);
    return DecoratedBox(
      decoration: BoxDecoration(borderRadius: radius, boxShadow: c.shadowLg),
      child: ClipRRect(
        borderRadius: radius,
        child: CustomPaint(
          painter: _HeroPainter(c),
          child: Padding(
            padding: const EdgeInsets.all(AppSpace.s2),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                for (int i = 0; i < children.length; i++) ...<Widget>[
                  if (i > 0) const SizedBox(height: AppSpace.tight),
                  children[i],
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Two elliptical glows, sized relative to the card as in `--hero-bg`.
class _HeroPainter extends CustomPainter {
  _HeroPainter(this.c);

  final AppColors c;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = c.heroBase);
    _glow(
      canvas,
      size,
      Offset(0, size.height),
      Size(0.8 * size.width, 0.8 * size.height),
      c.heroGlowBottom,
      0.6,
    );
    _glow(
      canvas,
      size,
      Offset(size.width, 0),
      Size(1.2 * size.width, 0.9 * size.height),
      c.heroGlowTop,
      0.55,
    );
  }

  static void _glow(
    Canvas canvas,
    Size size,
    Offset center,
    Size radii,
    Color color,
    double end,
  ) {
    canvas
      ..save()
      ..clipRect(Offset.zero & size)
      ..translate(center.dx, center.dy)
      ..scale(radii.width, radii.height)
      ..drawCircle(
        Offset.zero,
        1,
        Paint()
          ..shader = ui.Gradient.radial(
            Offset.zero,
            1,
            <Color>[color, color.withValues(alpha: 0)],
            <double>[0, end],
          ),
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_HeroPainter old) => old.c != c;
}

/// Whole part big, cents at 24 and 60% opacity ("$12,480" ".50").
class AmountText extends StatelessWidget {
  const AmountText({
    super.key,
    required this.whole,
    required this.cents,
    required this.color,
    this.style,
  });

  final String whole;
  final String cents;
  final Color color;

  /// Style of the whole part; the display style by default.
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final TextStyle big = (style ?? context.text.display).copyWith(
      color: color,
    );
    return Text.rich(
      TextSpan(
        style: big,
        children: <InlineSpan>[
          TextSpan(text: whole),
          TextSpan(
            text: cents,
            style: big.copyWith(
              fontSize: 24,
              // Same line height as the whole part, so the baseline shift
              // makes the line a bit taller, as in the design.
              height: (big.fontSize! * big.height!) / 24,
              leadingDistribution: TextLeadingDistribution.even,
              color: color.withValues(alpha: color.a * 0.6),
            ),
          ),
        ],
      ),
      maxLines: 1,
    );
  }
}

/// Soft label over a big white amount.
class HeroAmount extends StatelessWidget {
  const HeroAmount({
    super.key,
    required this.label,
    required this.amount,
    required this.symbol,
    this.gap = 0,
    this.trailing,
  });

  final String label;

  /// Between the label and the amount.
  final double gap;

  /// At the end of the label row (balance change).
  final Widget? trailing;

  /// Minor units.
  final int amount;
  final String symbol;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$label ${formatMoney(amount, symbol)}',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.label.copyWith(color: heroSoft),
                ),
              ),
              ?trailing,
            ],
          ),
          SizedBox(height: gap),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: AmountText(
              whole: wholePart(amount, symbol),
              cents: centsPart(amount),
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

/// Two label/value columns under a hairline.
class HeroSplit extends StatelessWidget {
  const HeroSplit({super.key, required this.left, required this.right});

  final ({String label, String value}) left;
  final ({String label, String value}) right;

  @override
  Widget build(BuildContext context) {
    Widget cell(({String label, String value}) x) => Expanded(
      child: MergeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              x.label,
              style: context.text.caption.copyWith(color: heroSoft),
            ),
            Text(
              x.value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.text.h4.copyWith(color: Colors.white),
            ),
          ],
        ),
      ),
    );
    return Container(
      padding: const EdgeInsets.only(top: AppSpace.tight),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0x1FFFFFFF))),
      ),
      child: Row(
        children: <Widget>[
          cell(left),
          const SizedBox(width: AppSpace.s2),
          cell(right),
        ],
      ),
    );
  }
}

typedef HeroActionItem = ({
  AppGlyph icon,
  String label,
  String semantics,
  VoidCallback onTap,
});

/// Equal-width translucent pill buttons.
class HeroActions extends StatelessWidget {
  const HeroActions({super.key, required this.items});

  final List<HeroActionItem> items;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        for (int i = 0; i < items.length; i++) ...<Widget>[
          if (i > 0) const SizedBox(width: AppSpace.s1),
          Expanded(child: _HeroAction(item: items[i])),
        ],
      ],
    );
  }
}

class _HeroAction extends StatelessWidget {
  const _HeroAction({required this.item});

  final HeroActionItem item;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: item.semantics,
      excludeSemantics: true,
      onTap: item.onTap,
      child: Material(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.md),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: item.onTap,
          splashColor: Colors.white.withValues(alpha: 0.12),
          highlightColor: Colors.white.withValues(alpha: 0.08),
          child: SizedBox(
            height: AppSize.heroAction,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                AppIcon(item.icon, size: 20, color: Colors.white),
                const SizedBox(height: AppSpace.half),
                Flexible(
                  child: Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.label.copyWith(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
