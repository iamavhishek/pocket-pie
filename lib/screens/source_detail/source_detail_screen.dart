import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/skeleton.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/helper/refresh.dart';
import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/blocs/source_detail/source_detail_bloc.dart';
import 'package:expense_manager_final/repositories/source/source_repo.dart';
import 'package:expense_manager_final/repositories/transaction/transaction_repo.dart';
import 'package:expense_manager_final/screens/source_detail/widget/source_balance_card.dart';
import 'package:expense_manager_final/screens/sources/widget/remove_source.dart';
import 'package:expense_manager_final/screens/sources/widget/source_sheet.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/empty_state.dart';
import 'package:expense_manager_final/widgets/list_row.dart';
import 'package:expense_manager_final/widgets/screen_header.dart';
import 'package:expense_manager_final/widgets/transaction_row.dart';

/// One source: balance, month in/out, Transfer / Add, its transactions,
/// Edit and Remove.
class SourceDetailScreen extends StatelessWidget {
  const SourceDetailScreen({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SourceDetailBloc>(
      create: (BuildContext context) => SourceDetailBloc(
        sourceRepo: context.read<SourceRepo>(),
        transactionRepo: context.read<TransactionRepo>(),
      )..add(SourceDetailEvent.fetched(id)),
      child: _SourceDetailView(id: id),
    );
  }
}

class _SourceDetailView extends StatelessWidget {
  const _SourceDetailView({required this.id});

  final int id;

  void _reload(BuildContext context) =>
      context.read<SourceDetailBloc>().add(SourceDetailEvent.fetched(id));

  /// Runs [action]; refetches this screen when it reports a change.
  Future<void> _then(BuildContext context, Future<bool> action) async {
    if (await action && context.mounted) _reload(context);
  }

  @override
  Widget build(BuildContext context) {
    final String symbol = context.select(
      (SettingsBloc b) => b.state.currencySymbol,
    );
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<SourceDetailBloc, SourceDetailState>(
          builder: (BuildContext context, SourceDetailState state) {
            final SourceWithBalance? s = state.source;
            if (state.status == SourceDetailStatus.failure ||
                (state.status == SourceDetailStatus.loaded && s == null)) {
              return const Column(
                children: <Widget>[
                  PushHeader(title: ''),
                  Expanded(
                    child: EmptyState(
                      icon: AppGlyphs.search,
                      title: 'Source not found',
                      message: 'It may have been removed.',
                    ),
                  ),
                ],
              );
            }
            if (s == null) {
              return const Column(
                children: <Widget>[
                  PushHeader(title: ''),
                  Expanded(
                    child: SkeletonBody(
                      label: 'Loading source',
                      children: <Widget>[
                        SkeletonBar(height: 208, radius: AppRadius.lg),
                        SizedBox(height: AppSpace.s3),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSpace.s1,
                            ),
                            child: SkeletonBar(height: 16, width: 96),
                          ),
                        ),
                        SizedBox(height: AppSpace.s1),
                        AppCard.flush(
                          child: Column(
                            children: <Widget>[
                              SkeletonRow(),
                              SkeletonRow(),
                              SkeletonRow(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }
            final DateTime now = DateTime.now();
            return Column(
              children: <Widget>[
                PushHeader(
                  title: s.source.name,
                  action: AppIconButton(
                    icon: AppGlyphs.edit,
                    tooltip: 'Edit source',
                    filled: true,
                    onPressed: () async {
                      final int? saved = await showSourceSheet(
                        context,
                        editing: s,
                      );
                      if (saved != null && context.mounted) {
                        refreshAfterWrite(context);
                        _reload(context);
                      }
                    },
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpace.s2,
                      AppSpace.s1,
                      AppSpace.s2,
                      AppSpace.s4,
                    ),
                    children: <Widget>[
                      SourceBalanceCard(
                        source: s,
                        transactions: state.transactions,
                        symbol: symbol,
                        onTransfer: () => _then(
                          context,
                          openAddTransaction(
                            context,
                            type: 'transfer',
                            sourceId: s.source.id,
                          ),
                        ),
                        onAdd: () => _then(
                          context,
                          openAddTransaction(context, sourceId: s.source.id),
                        ),
                      ),
                      const SizedBox(height: AppSpace.s2),
                      if (state.transactions.isEmpty)
                        AppCard(
                          child: EmptyState(
                            icon: AppGlyphs.list,
                            title: 'Nothing here yet',
                            message:
                                'Expenses, income and transfers for '
                                '${s.source.name} show up here.',
                          ),
                        )
                      else
                        for (final (int i, List<TransactionDetail> month)
                            in _byMonth(state.transactions)
                                .indexed) ...<Widget>[
                          if (i > 0) const SizedBox(height: AppSpace.s2),
                          DayHead(
                            title: _monthTitle(month.first, now),
                            value: month.length == 1
                                ? '1 transaction'
                                : '${month.length} transactions',
                          ),
                          const SizedBox(height: AppSpace.s1),
                          AppCard.flush(
                            child: Column(
                              children: <Widget>[
                                for (final TransactionDetail d in month)
                                  TransactionRow(
                                    detail: d,
                                    symbol: symbol,
                                    perspectiveSourceId: s.source.id,
                                    subtitle: _subtitle(d, now),
                                    onTap: () => _then(
                                      context,
                                      openTransaction(
                                        context,
                                        d.transaction.id,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      const SizedBox(height: AppSpace.s2),
                      AppButton(
                        label: 'Remove source',
                        icon: AppGlyphs.trash,
                        variant: AppButtonVariant.dangerTonal,
                        onPressed: () async {
                          if (await removeSource(context, s) &&
                              context.mounted) {
                            context.pop();
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  /// [rows] (newest first) split into months.
  static List<List<TransactionDetail>> _byMonth(List<TransactionDetail> rows) {
    final List<List<TransactionDetail>> months = <List<TransactionDetail>>[];
    DateTime? current;
    for (final TransactionDetail d in rows) {
      final DateTime at = d.transaction.occurredAt;
      final DateTime month = DateTime(at.year, at.month);
      if (month != current) months.add(<TransactionDetail>[]);
      current = month;
      months.last.add(d);
    }
    return months;
  }

  /// "December", with the year when it isn't this one.
  static String _monthTitle(TransactionDetail d, DateTime now) {
    final DateTime at = d.transaction.occurredAt;
    return at.year == now.year
        ? monthLong[at.month - 1]
        : formatMonthYearLong(at);
  }

  /// "Groceries · Today" / "Transfer · Dec 20".
  static String _subtitle(TransactionDetail d, DateTime now) {
    final String when = formatShortDay(d.transaction.occurredAt, now);
    final String what = d.transaction.type == TransactionType.transfer
        ? 'Transfer'
        : (d.category?.name ?? 'Uncategorized');
    return '$what · $when';
  }
}
