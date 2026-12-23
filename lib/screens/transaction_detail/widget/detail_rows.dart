import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/widgets/app_card.dart';

/// Label / value rows: category or from/to, source, date, note.
class DetailRows extends StatelessWidget {
  const DetailRows({super.key, required this.detail});

  final TransactionDetail detail;

  @override
  Widget build(BuildContext context) {
    final TransactionEntry t = detail.transaction;
    final DateTime at = t.occurredAt;
    final List<(String, String)> rows = <(String, String)>[
      if (t.type == TransactionType.transfer) ...<(String, String)>[
        ('From', detail.source.name),
        ('To', detail.toSource?.name ?? '—'),
      ] else ...<(String, String)>[
        ('Category', detail.category?.name ?? 'Uncategorized'),
        (
          t.type == TransactionType.income ? 'Deposited to' : 'Source',
          detail.source.name,
        ),
      ],
      (
        'Date',
        '${weekdayShort[at.weekday - 1]}, '
            '${at.year == DateTime.now().year ? '${monthShort[at.month - 1]} ${at.day}' : formatDate(at)}'
            ' · ${formatTime(at)}',
      ),
      if (t.note != null && t.note!.isNotEmpty) ('Note', t.note!),
    ];
    return AppCard.flush(
      child: Column(
        children: <Widget>[
          for (final (String label, String value) in rows)
            _Row(label: label, value: value),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return MergeSemantics(
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSize.rowOneLine),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpace.tight,
            vertical: AppSpace.s1,
          ),
          child: Row(
            spacing: AppSpace.s2,
            children: <Widget>[
              Text(
                label,
                style: context.text.body.copyWith(color: c.textSecondary),
              ),
              Expanded(
                child: Text(
                  value,
                  textAlign: TextAlign.end,
                  style: context.text.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
