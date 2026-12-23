import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/helper/refresh.dart';
import 'package:expense_manager_final/blocs/home/home_bloc.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/utils/money.dart';
import 'package:expense_manager_final/widgets/app_icon.dart';
import 'package:expense_manager_final/widgets/hero_card.dart';

/// Dark card: total balance, change since last month, month income and
/// expense, quick actions.
class BalanceHero extends StatelessWidget {
  const BalanceHero({super.key, required this.state, required this.symbol});

  final HomeState state;
  final String symbol;

  static bool _isCurrent(DateTime? m, DateTime now) =>
      m == null || (m.year == now.year && m.month == now.month);

  /// Balance change this month in percent. Null for other months, or when
  /// there is nothing to compare with.
  static double? changeOf(HomeState state, DateTime now) {
    if (state.month == null || !_isCurrent(state.month, now)) return null;
    final PeriodSummary s = state.summary;
    final int start = state.totalBalance - s.net;
    if (start <= 0 || s.net == 0) return null;
    return s.net * 100 / start;
  }

  @override
  Widget build(BuildContext context) {
    final PeriodSummary s = state.summary;
    final DateTime now = DateTime.now();
    final double? change = changeOf(state, now);
    return HeroCard(
      children: <Widget>[
        HeroAmount(
          // The balance is always today's, whatever month is shown.
          label: _isCurrent(state.month, now)
              ? 'Total balance'
              : 'Total balance today',
          amount: state.totalBalance,
          symbol: symbol,
          trailing: change == null ? null : _Delta(percent: change),
        ),
        HeroSplit(
          left: (
            label: 'Income',
            value: formatMoney(s.income, symbol, plus: true),
          ),
          right: (label: 'Expense', value: formatMoney(-s.expense, symbol)),
        ),
        HeroActions(
          items: <HeroActionItem>[
            (
              icon: AppGlyphs.up,
              label: 'Expense',
              semantics: 'Add expense',
              onTap: () => openAddTransaction(context, type: 'expense'),
            ),
            (
              icon: AppGlyphs.down,
              label: 'Income',
              semantics: 'Add income',
              onTap: () => openAddTransaction(context, type: 'income'),
            ),
            (
              icon: AppGlyphs.swap,
              label: 'Transfer',
              semantics: 'Add transfer',
              onTap: () => openAddTransaction(context, type: 'transfer'),
            ),
          ],
        ),
      ],
    );
  }
}

/// "+12.4% this month": green when up, red when down.
class _Delta extends StatelessWidget {
  const _Delta({required this.percent});

  final double percent;

  @override
  Widget build(BuildContext context) {
    final bool up = percent > 0;
    final Color fg = up ? const Color(0xFF86EFAC) : const Color(0xFFFCA5A5);
    final Color bg = up ? const Color(0x294ADE80) : const Color(0x29F87171);
    final String sign = up ? '+' : minusSign;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.s1,
        vertical: AppSpace.half,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpace.half,
        children: <Widget>[
          Transform.flip(
            flipY: !up,
            child: AppIcon(AppGlyphs.trend, size: 16, color: fg),
          ),
          Text(
            '$sign${percent.abs().toStringAsFixed(1)}% this month',
            style: context.text.captionStrong.copyWith(color: fg),
          ),
        ],
      ),
    );
  }
}
