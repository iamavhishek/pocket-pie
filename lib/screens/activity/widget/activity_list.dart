import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/list_row.dart';
import 'package:expense_manager_final/blocs/helper/refresh.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/utils/money.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/transaction_row.dart';

/// Transactions grouped by day, each day in a card with its net. Search
/// results and amount sorting show one flat card. Swipe a row left to
/// delete it.
class ActivityList extends StatelessWidget {
  const ActivityList({
    super.key,
    required this.rows,
    required this.symbol,
    required this.onDelete,
    this.query,
    this.grouped = true,
  });

  final List<TransactionDetail> rows;
  final String symbol;
  final ValueChanged<int> onDelete;

  /// Search text, highlighted in the titles.
  final String? query;
  final bool grouped;

  static List<List<TransactionDetail>> groupByDay(
    List<TransactionDetail> rows,
  ) {
    final List<List<TransactionDetail>> days = <List<TransactionDetail>>[];
    for (final TransactionDetail d in rows) {
      if (days.isEmpty ||
          !isSameDay(
            days.last.first.transaction.occurredAt,
            d.transaction.occurredAt,
          )) {
        days.add(<TransactionDetail>[d]);
      } else {
        days.last.add(d);
      }
    }
    return days;
  }

  String _title(List<TransactionDetail> group, DateTime now) {
    if (grouped) {
      return formatDayHeader(group.first.transaction.occurredAt, now);
    }
    return group.length == 1 ? '1 result' : '${group.length} results';
  }

  @override
  Widget build(BuildContext context) {
    final List<List<TransactionDetail>> groups = grouped
        ? groupByDay(rows)
        : <List<TransactionDetail>>[rows];
    final DateTime now = DateTime.now();
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.s2),
      sliver: SliverList.builder(
        itemCount: groups.length,
        itemBuilder: (BuildContext context, int i) => _Group(
          title: _title(groups[i], now),
          rows: groups[i],
          now: now,
          symbol: symbol,
          onDelete: onDelete,
          query: query,
          showDate: !grouped,
        ),
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({
    required this.title,
    required this.rows,
    required this.now,
    required this.symbol,
    required this.onDelete,
    required this.query,
    required this.showDate,
  });

  final String title;
  final List<TransactionDetail> rows;
  final DateTime now;
  final String symbol;
  final ValueChanged<int> onDelete;
  final String? query;

  /// Adds the day to the subtitles ("Food · Cash · Today").
  final bool showDate;

  @override
  Widget build(BuildContext context) {
    int net = 0;
    for (final TransactionDetail d in rows) {
      net += switch (d.transaction.type) {
        TransactionType.income => d.transaction.amount,
        TransactionType.expense => -d.transaction.amount,
        TransactionType.transfer => 0,
      };
    }
    return Padding(
      padding: const EdgeInsets.only(top: AppSpace.s2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          DayHead(
            title: title,
            value: formatMoney(net, symbol, plus: net > 0),
          ),
          const SizedBox(height: AppSpace.s1),
          AppCard.flush(
            child: Column(
              children: <Widget>[
                for (final TransactionDetail d in rows)
                  Dismissible(
                    key: ValueKey<int>(d.transaction.id),
                    direction: DismissDirection.endToStart,
                    onDismissed: (_) => onDelete(d.transaction.id),
                    background: const SwipeAction(label: 'Delete'),
                    child: TransactionRow(
                      detail: d,
                      symbol: symbol,
                      highlight: query,
                      subtitle: showDate
                          ? '${transactionSubtitle(d)} · '
                                '${formatShortDay(d.transaction.occurredAt, now)}'
                          : null,
                      caption: formatRelativeTime(
                        d.transaction.occurredAt,
                        now,
                      ),
                      onTap: () => openTransaction(context, d.transaction.id),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
