import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/helper/refresh.dart';
import 'package:expense_manager_final/blocs/home/home_bloc.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/router/router_path.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/list_row.dart';
import 'package:expense_manager_final/widgets/transaction_row.dart';

/// Latest transactions of the month with "See all".
class RecentSection extends StatelessWidget {
  const RecentSection({super.key, required this.state, required this.symbol});

  final HomeState state;
  final String symbol;

  @override
  Widget build(BuildContext context) {
    if (state.recent.isEmpty) return const SizedBox.shrink();
    final DateTime now = DateTime.now();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        SectionTitle(
          title: 'Recent',
          // 48 wide, 40 high: 8 over the 24 title row on each side.
          trailing: Transform.translate(
            offset: const Offset(AppSpace.s1, 0),
            child: SizedBox(
              height: AppSize.pill,
              child: AppLink(
                label: 'See all',
                onPressed: () => context.go(RoutePath.activity),
              ),
            ),
          ),
        ),
        AppCard.flush(
          child: Column(
            children: <Widget>[
              for (final TransactionDetail d in state.recent)
                TransactionRow(
                  detail: d,
                  symbol: symbol,
                  caption: formatShortDay(d.transaction.occurredAt, now),
                  onTap: () => openTransaction(context, d.transaction.id),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
