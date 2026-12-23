import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/home/home_bloc.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/utils/money.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/charts.dart';

/// "Where it went": donut of the top four categories plus Other.
class SpendingCard extends StatelessWidget {
  const SpendingCard({super.key, required this.state, required this.symbol});

  final HomeState state;
  final String symbol;

  static const int shown = 4;

  /// The category's own color, or the next free one when a larger slice
  /// already has it. Gray (the last) is left for "Other".
  static Color _pick(AppColors c, int color, Set<int> used) {
    final int colors = c.categoryCount - 1;
    int i = color % c.categoryCount;
    for (int n = 0; n < colors && (used.contains(i) || i == colors); n++) {
      i = (i + 1) % colors;
    }
    used.add(i);
    return c.category(i).fg;
  }

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final List<CategoryTotal> top = state.spending.take(shown).toList();
    final int other = state.spending
        .skip(shown)
        .fold<int>(0, (int s, CategoryTotal t) => s + t.total);
    final Set<int> used = <int>{};
    final List<({String name, int total, Color color})> rows =
        <({String name, int total, Color color})>[
          for (final CategoryTotal t in top)
            (
              name: t.category?.name ?? 'Uncategorized',
              total: t.total,
              color: t.category == null
                  ? c.textSecondary
                  : _pick(c, t.category!.color, used),
            ),
          if (other > 0) (name: 'Other', total: other, color: c.borderStrong),
        ];
    final int spent = state.summary.expense;
    final String label = rows
        .map(
          (({String name, int total, Color color}) r) =>
              '${r.name} ${spent == 0 ? 0 : (r.total * 100 / spent).round()}%',
        )
        .join(', ');
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(child: Text('Where it went', style: context.text.h3)),
              Text(
                state.month == null ? '' : monthLong[state.month!.month - 1],
                style: context.text.caption.copyWith(color: c.textSecondary),
              ),
            ],
          ),
          const SizedBox(height: AppSpace.s2),
          if (rows.isEmpty)
            Text(
              state.month == null
                  ? ''
                  : 'No expenses in ${monthLong[state.month!.month - 1]}.',
              style: context.text.bodySm.copyWith(color: c.textSecondary),
            )
          else
            Row(
              children: <Widget>[
                DonutChart(
                  semanticsLabel: label,
                  slices: <DonutSlice>[
                    for (final ({String name, int total, Color color}) r
                        in rows)
                      (value: r.total.toDouble(), color: r.color),
                  ],
                  center: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        'Spent',
                        style: context.text.caption.copyWith(
                          color: c.textSecondary,
                        ),
                      ),
                      // Stays inside the ring, however long it is.
                      SizedBox(
                        width: DonutChart.centerWidth,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            formatMoneyShort(spent ~/ 100 * 100, symbol),
                            style: context.text.h4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpace.s2),
                Expanded(
                  child: Column(
                    spacing: AppSpace.half,
                    children: <Widget>[
                      for (final ({String name, int total, Color color}) r
                          in rows)
                        Row(
                          children: <Widget>[
                            LegendDot(color: r.color),
                            const SizedBox(width: AppSpace.s1),
                            Expanded(
                              child: Text(
                                r.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.text.bodySm,
                              ),
                            ),
                            const SizedBox(width: AppSpace.half),
                            Text(
                              formatMoneyShort(r.total ~/ 100 * 100, symbol),
                              style: context.text.bodySm.copyWith(
                                color: c.textSecondary,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
