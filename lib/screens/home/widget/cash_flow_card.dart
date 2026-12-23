import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/home/home_bloc.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/charts.dart';

/// "Cash flow": income and expense of the last six months. The shown month
/// is highlighted.
class CashFlowCard extends StatelessWidget {
  const CashFlowCard({super.key, required this.state, required this.symbol});

  final HomeState state;
  final String symbol;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final TextStyle key = context.text.caption.copyWith(color: c.textSecondary);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(child: Text('Cash flow', style: context.text.h3)),
              LegendDot(color: c.success),
              const SizedBox(width: AppSpace.s1),
              Text('In', style: key),
              const SizedBox(width: AppSpace.s2),
              LegendDot(color: c.danger),
              const SizedBox(width: AppSpace.s1),
              Text('Out', style: key),
            ],
          ),
          const SizedBox(height: AppSpace.s2),
          if (state.flow.isNotEmpty)
            CashFlowChart(
              symbol: symbol,
              semanticsLabel: 'Income and expense, last 6 months',
              bars: <FlowBar>[
                for (final MonthTotal m in state.flow)
                  (
                    label: monthShort[m.month.month - 1],
                    income: m.income,
                    expense: m.expense,
                    past: m.month != state.month,
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
