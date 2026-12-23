import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/utils/app_icons.dart';
import 'package:expense_manager_final/utils/money.dart';
import 'package:expense_manager_final/widgets/icon_tile.dart';
import 'package:expense_manager_final/widgets/list_row.dart';

/// Note on one line for list rows; line breaks become spaces.
String _oneLine(String note) =>
    note.trim().replaceAll(RegExp(r'\s*\n\s*'), ' ');

/// Title for a transaction: its note, else the category, else a transfer
/// label ("Bank → Cash").
String transactionTitle(TransactionDetail d) {
  final String? note = d.transaction.note;
  if (note != null && note.isNotEmpty) return _oneLine(note);
  if (d.transaction.type == TransactionType.transfer) {
    return 'Transfer';
  }
  return d.category?.name ?? 'Uncategorized';
}

/// "Food · Cash", "Transfer", "Uncategorized · Bank".
String transactionSubtitle(TransactionDetail d) {
  if (d.transaction.type == TransactionType.transfer) {
    return '${d.source.name} → ${d.toSource?.name ?? '?'}';
  }
  final String? note = d.transaction.note;
  // Without a note the category is already the title.
  return note == null || note.isEmpty
      ? d.source.name
      : '${d.category?.name ?? 'Uncategorized'} · ${d.source.name}';
}

/// Signed, colored amount for a transaction. Transfers are neutral.
({String text, Color color}) transactionAmount(
  TransactionDetail d,
  AppColors c,
  String symbol,
) {
  final int amount = d.transaction.amount;
  return switch (d.transaction.type) {
    TransactionType.expense => (
      text: formatMoney(-amount, symbol),
      color: c.danger,
    ),
    TransactionType.income => (
      text: formatMoney(amount, symbol, plus: true),
      color: c.success,
    ),
    TransactionType.transfer => (
      text: formatMoney(amount, symbol),
      color: c.textPrimary,
    ),
  };
}

Tone transactionTone(TransactionDetail d, AppColors c) =>
    d.transaction.type == TransactionType.transfer || d.category == null
    ? c.neutral
    : c.category(d.category!.color);

AppGlyph transactionIcon(TransactionDetail d) =>
    d.transaction.type == TransactionType.transfer
    ? AppIcons.of('swap')
    : AppIcons.of(d.category?.icon ?? 'tag');

/// List row for a transaction, with an optional caption (time) under the
/// amount. With [perspectiveSourceId] (source detail), a transfer reads
/// "To Cash" / "From Bank" and is signed for that source.
class TransactionRow extends StatelessWidget {
  const TransactionRow({
    super.key,
    required this.detail,
    required this.symbol,
    this.caption,
    this.onTap,
    this.perspectiveSourceId,
    this.subtitle,
    this.highlight,
  });

  final TransactionDetail detail;
  final String symbol;
  final String? caption;
  final VoidCallback? onTap;
  final int? perspectiveSourceId;

  /// Replaces the default subtitle.
  final String? subtitle;

  /// Search text to mark in the title.
  final String? highlight;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    ({String text, Color color}) amount = transactionAmount(detail, c, symbol);
    String title = transactionTitle(detail);
    final int? me = perspectiveSourceId;
    if (me != null && detail.transaction.type == TransactionType.transfer) {
      final bool outgoing = detail.transaction.sourceId == me;
      final int a = detail.transaction.amount;
      amount = outgoing
          ? (text: formatMoney(-a, symbol), color: c.textPrimary)
          : (text: formatMoney(a, symbol, plus: true), color: c.success);
      final String? note = detail.transaction.note;
      title = note != null && note.isNotEmpty
          ? _oneLine(note)
          : (outgoing
                ? 'To ${detail.toSource?.name ?? '?'}'
                : 'From ${detail.source.name}');
    }
    return ListRow(
      onTap: onTap,
      leading: IconTile(
        icon: transactionIcon(detail),
        tone: transactionTone(detail, c),
      ),
      title: title,
      highlight: highlight,
      subtitle: subtitle ?? transactionSubtitle(detail),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            amount.text,
            style: context.text.h4.copyWith(color: amount.color),
          ),
          if (caption != null)
            Text(
              caption!,
              style: context.text.caption.copyWith(color: c.textSecondary),
            ),
        ],
      ),
    );
  }
}
