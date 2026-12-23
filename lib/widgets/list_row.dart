import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/widgets/app_icon.dart';

/// Row inside an [AppCard.flush]: leading tile, title, optional subtitle,
/// trailing. 72 high with a subtitle, 56 without. The press highlight is
/// inset in the card with a 16 radius.
class ListRow extends StatelessWidget {
  const ListRow({
    super.key,
    required this.title,
    this.subtitle,
    this.note,
    this.leading,
    this.trailing,
    this.onTap,
    this.titleColor,
    this.highlight,
    this.tightEnd = false,
    this.compact = false,
  });

  final String title;
  final String? subtitle;

  /// Caption under a one-line title ("8:00 PM"). The row stays one-line high.
  final String? note;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? titleColor;

  /// Marks this text in the title (search).
  final String? highlight;

  /// Pulls trailing icon buttons 8 towards the edge.
  final bool tightEnd;

  /// 14px title and 12px subtitle, to match form fields (picker sheets).
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final TextStyle titleStyle = context.text.bodyMedium
        .copyWith(color: titleColor)
        .merge(
          compact
              ? TextStyle(
                  fontSize: context.text.bodySm.fontSize,
                  height: context.text.bodySm.height,
                  letterSpacing: context.text.bodySm.letterSpacing,
                )
              : null,
        );
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.lg - AppSpace.half),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: subtitle == null ? AppSize.rowOneLine : AppSize.rowTwoLine,
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpace.tight,
            AppSpace.half,
            tightEnd ? AppSpace.half : AppSpace.tight,
            AppSpace.half,
          ),
          child: Row(
            children: <Widget>[
              if (leading != null) ...<Widget>[
                leading!,
                const SizedBox(width: AppSpace.tight),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text.rich(
                      _marked(title, highlight, c.warningSubtle),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: titleStyle,
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style:
                            (compact
                                    ? context.text.caption
                                    : context.text.bodySm)
                                .copyWith(color: c.textSecondary),
                      ),
                    if (note != null)
                      Text(
                        note!,
                        style: context.text.caption.copyWith(
                          color: c.textSecondary,
                        ),
                      ),
                  ],
                ),
              ),
              if (trailing != null) ...<Widget>[
                const SizedBox(width: AppSpace.s2),
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// [text] with every match of [query] on a [mark] background.
  static TextSpan _marked(String text, String? query, Color mark) {
    final String q = query?.trim().toLowerCase() ?? '';
    final String lower = text.toLowerCase();
    if (q.isEmpty || lower.length != text.length) return TextSpan(text: text);
    final List<TextSpan> spans = <TextSpan>[];
    int at = 0;
    for (int m = lower.indexOf(q); m >= 0; m = lower.indexOf(q, at)) {
      spans
        ..add(TextSpan(text: text.substring(at, m)))
        ..add(
          TextSpan(
            text: text.substring(m, m + q.length),
            style: TextStyle(backgroundColor: mark),
          ),
        );
      at = m + q.length;
    }
    return TextSpan(
      children: <TextSpan>[
        ...spans,
        TextSpan(text: text.substring(at)),
      ],
    );
  }
}

/// Chevron for tappable settings rows.
class RowChevron extends StatelessWidget {
  const RowChevron({super.key, this.value});

  /// Current value shown before the chevron ("System", "USD").
  final String? value;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (value != null) ...<Widget>[
          Text(
            value!,
            style: context.text.bodySm.copyWith(color: c.textSecondary),
          ),
          const SizedBox(width: AppSpace.s2),
        ],
        AppIcon(AppGlyphs.chevron, color: c.textSecondary),
      ],
    );
  }
}

/// Label above a card or list, inset 8 ("Recent", "MANAGE").
class SectionTitle extends StatelessWidget {
  const SectionTitle({
    super.key,
    required this.title,
    this.trailing,
    this.overline = false,
  });

  final String title;
  final Widget? trailing;

  /// Uppercase, wide tracking, secondary color.
  final bool overline;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.s1),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                overline ? title.toUpperCase() : title,
                semanticsLabel: title,
                style: overline
                    ? context.text.overline.copyWith(color: c.textSecondary)
                    : context.text.h3,
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// Day or period header above a list card: overline left, caption right,
/// 32 high and bottom-aligned ("TODAY · TUE 23", "−$57.40").
class DayHead extends StatelessWidget {
  const DayHead({super.key, required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final Color muted = context.colors.textSecondary;
    return Container(
      constraints: const BoxConstraints(minHeight: AppSpace.s3),
      alignment: Alignment.bottomCenter,
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.s1),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title.toUpperCase(),
                semanticsLabel: title,
                style: context.text.overline.copyWith(color: muted),
              ),
            ),
          ),
          Text(value, style: context.text.caption.copyWith(color: muted)),
        ],
      ),
    );
  }
}

/// Red 88-wide action behind a row swiped left (Delete, Remove).
class SwipeAction extends StatelessWidget {
  const SwipeAction({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        width: 88,
        decoration: BoxDecoration(
          color: c.danger,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            AppIcon(AppGlyphs.trash, color: c.onBrand),
            const SizedBox(height: AppSpace.half),
            Text(
              label,
              style: context.text.captionStrong.copyWith(color: c.onBrand),
            ),
          ],
        ),
      ),
    );
  }
}

/// Muted caption under a card, inset 8.
class CardNote extends StatelessWidget {
  const CardNote(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSpace.s1),
    child: Text(
      text,
      style: context.text.caption.copyWith(
        color: context.colors.textSecondary,
        // Tabular figures would widen the hyphens.
        fontFeatures: const <FontFeature>[],
      ),
    ),
  );
}
