import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/hero_card.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/utils/money.dart';

/// Balance with money in / out of this source this month.
class SourceBalanceCard extends StatelessWidget {
  const SourceBalanceCard({
    super.key,
    required this.source,
    required this.transactions,
    required this.symbol,
    required this.onTransfer,
    required this.onAdd,
  });

  final SourceWithBalance source;
  final List<TransactionDetail> transactions;
  final String symbol;
  final VoidCallback onTransfer;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();
    final int id = source.source.id;
    int moneyIn = 0;
    int moneyOut = 0;
    for (final TransactionDetail d in transactions) {
      final DateTime at = d.transaction.occurredAt;
      if (at.year != now.year || at.month != now.month) continue;
      final int a = d.transaction.amount;
      switch (d.transaction.type) {
        case TransactionType.income:
          moneyIn += a;
        case TransactionType.expense:
          moneyOut += a;
        case TransactionType.transfer:
          if (d.transaction.sourceId == id) {
            moneyOut += a;
          } else {
            moneyIn += a;
          }
      }
    }
    return HeroCard(
      children: <Widget>[
        HeroAmount(label: 'Balance', amount: source.balance, symbol: symbol),
        HeroSplit(
          left: (
            label: 'In this month',
            value: formatMoney(moneyIn, symbol, plus: true),
          ),
          right: (
            label: 'Out this month',
            value: formatMoney(-moneyOut, symbol),
          ),
        ),
        HeroActions(
          items: <HeroActionItem>[
            (
              icon: AppGlyphs.swap,
              label: 'Transfer',
              semantics: 'Transfer',
              onTap: onTransfer,
            ),
            (
              icon: AppGlyphs.add,
              label: 'Add',
              semantics: 'Add transaction',
              onTap: onAdd,
            ),
          ],
        ),
      ],
    );
  }
}
