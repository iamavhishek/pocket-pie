import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/money.dart';
import 'package:expense_manager_final/widgets/app_card.dart';

/// Income, expense and net of the rows shown. Transfers don't count.
class ActivitySummary extends StatelessWidget {
  const ActivitySummary({super.key, required this.rows, required this.symbol});

  final List<TransactionDetail> rows;
  final String symbol;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    int income = 0;
    int expense = 0;
    for (final TransactionDetail d in rows) {
      switch (d.transaction.type) {
        case TransactionType.income:
          income += d.transaction.amount;
        case TransactionType.expense:
          expense += d.transaction.amount;
        case TransactionType.transfer:
          break;
      }
    }
    final int net = income - expense;
    // Whole units, as in the design ("+$4,200 −$1,865 $2,335").
    int whole(int minor) => minor ~/ 100 * 100;
    final Widget divider = VerticalDivider(
      width: 1,
      thickness: 1,
      color: c.border,
    );
    return AppCard(
      padding: const EdgeInsets.symmetric(vertical: AppSpace.s2),
      child: IntrinsicHeight(
        child: Row(
          children: <Widget>[
            _Cell(
              label: 'Income',
              value: formatMoneyShort(whole(income), symbol, plus: income > 0),
              color: c.success,
            ),
            divider,
            _Cell(
              label: 'Expense',
              value: formatMoneyShort(whole(-expense), symbol),
              color: c.danger,
            ),
            divider,
            _Cell(
              label: 'Net',
              value: formatMoneyShort(whole(net), symbol),
              color: c.textPrimary,
            ),
          ],
        ),
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: MergeSemantics(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.s2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                label,
                style: context.text.caption.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  value,
                  style: context.text.h4.copyWith(color: color),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
