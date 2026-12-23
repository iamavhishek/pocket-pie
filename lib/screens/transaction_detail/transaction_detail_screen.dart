import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/skeleton.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/hero_card.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/helper/refresh.dart';
import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/blocs/transaction_detail/transaction_detail_bloc.dart';
import 'package:expense_manager_final/repositories/transaction/transaction_repo.dart';
import 'package:expense_manager_final/screens/transaction_detail/widget/detail_rows.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/services/router/router_path.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/money.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/empty_state.dart';
import 'package:expense_manager_final/widgets/icon_tile.dart';
import 'package:expense_manager_final/widgets/screen_header.dart';
import 'package:expense_manager_final/widgets/transaction_row.dart';

/// One transaction: amount, category, source, date, note; Edit, Duplicate,
/// Delete. Pops a [TransactionOutcome] when something should change.
class TransactionDetailScreen extends StatelessWidget {
  const TransactionDetailScreen({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TransactionDetailBloc>(
      create: (BuildContext context) =>
          TransactionDetailBloc(repo: context.read<TransactionRepo>())
            ..add(TransactionDetailEvent.fetched(id)),
      child: _DetailView(id: id),
    );
  }
}

class _DetailView extends StatefulWidget {
  const _DetailView({required this.id});

  final int id;

  @override
  State<_DetailView> createState() => _DetailViewState();
}

class _DetailViewState extends State<_DetailView> {
  /// Set after an edit or duplicate, so closing reports a change.
  bool _changed = false;

  void _close() => context.pop(_changed ? TransactionOutcome.changed : null);

  Future<void> _edit() async {
    final bool? saved = await context.push<bool>(
      RoutePath.transactionEditFor(widget.id),
    );
    if (saved == true && mounted) {
      _changed = true;
      refreshAfterWrite(context);
      context.read<TransactionDetailBloc>().add(
        TransactionDetailEvent.fetched(widget.id),
      );
    }
  }

  Future<void> _duplicate() async {
    final bool saved = await openAddTransaction(context, copyOf: widget.id);
    if (saved) _changed = true;
  }

  static String _typeLabel(TransactionType t) => switch (t) {
    TransactionType.expense => 'Expense',
    TransactionType.income => 'Income',
    TransactionType.transfer => 'Transfer',
  };

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final String symbol = context.select(
      (SettingsBloc b) => b.state.currencySymbol,
    );
    return PopScope<Object?>(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (!didPop) _close();
      },
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<TransactionDetailBloc, TransactionDetailState>(
            builder: (BuildContext context, TransactionDetailState state) {
              final TransactionDetail? d = state.detail;
              if (state.status == TransactionDetailStatus.failure ||
                  (state.status == TransactionDetailStatus.loaded &&
                      d == null)) {
                return Column(
                  children: <Widget>[
                    PushHeader(title: '', onBack: _close),
                    const Expanded(
                      child: EmptyState(
                        icon: AppGlyphs.search,
                        title: 'Transaction not found',
                        message: 'It may have been deleted.',
                      ),
                    ),
                  ],
                );
              }
              if (d == null) {
                return Column(
                  children: <Widget>[
                    PushHeader(title: '', onBack: _close),
                    const Expanded(child: _Loading()),
                  ],
                );
              }
              final ({String text, Color color}) amount = transactionAmount(
                d,
                c,
                symbol,
              );
              return Column(
                children: <Widget>[
                  PushHeader(
                    title: _typeLabel(d.transaction.type),
                    onBack: _close,
                    action: AppIconButton(
                      icon: AppGlyphs.edit,
                      tooltip: 'Edit',
                      filled: true,
                      onPressed: _edit,
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpace.s2,
                        AppSpace.s2,
                        AppSpace.s2,
                        AppSpace.s4,
                      ),
                      children: <Widget>[
                        Center(
                          child: IconTile(
                            icon: transactionIcon(d),
                            tone: transactionTone(d, c),
                            size: 64,
                          ),
                        ),
                        const SizedBox(height: AppSpace.s2),
                        // The header already says "Transfer".
                        if (transactionTitle(d) !=
                            _typeLabel(d.transaction.type))
                          Text(
                            transactionTitle(d),
                            textAlign: TextAlign.center,
                            style: context.text.h3,
                          ),
                        Semantics(
                          label: amount.text,
                          excludeSemantics: true,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: AmountText(
                              whole: amount.text.substring(
                                0,
                                amount.text.length - 3,
                              ),
                              cents: centsPart(d.transaction.amount),
                              color: amount.color,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpace.s3),
                        DetailRows(detail: d),
                        const SizedBox(height: AppSpace.s2),
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: AppButton(
                                label: 'Duplicate',
                                icon: AppGlyphs.copy,
                                variant: AppButtonVariant.tonal,
                                onPressed: _duplicate,
                              ),
                            ),
                            const SizedBox(width: AppSpace.s1),
                            Expanded(
                              child: AppButton(
                                label: 'Delete',
                                icon: AppGlyphs.trash,
                                variant: AppButtonVariant.dangerTonal,
                                onPressed: () => context.pop(
                                  TransactionOutcome.deleteRequested,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Placeholder with the loaded layout: tile, title, amount, details.
class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) => const SkeletonBody(
    label: 'Loading transaction',
    top: AppSpace.s2,
    children: <Widget>[
      Center(child: SkeletonBar(height: 64, width: 64, radius: AppRadius.lg)),
      SizedBox(height: AppSpace.s2 + AppSpace.half),
      Center(child: SkeletonBar(height: 16, width: 96)),
      SizedBox(height: AppSpace.s2),
      Center(child: SkeletonBar(height: 32, width: 144)),
      SizedBox(height: AppSpace.s3 + AppSpace.s1),
      AppCard.flush(
        child: Column(
          children: <Widget>[
            SkeletonRow(tile: 0, twoLines: false),
            SkeletonRow(tile: 0, twoLines: false),
            SkeletonRow(tile: 0, twoLines: false, trailing: 144),
            SkeletonRow(tile: 0, twoLines: false),
          ],
        ),
      ),
    ],
  );
}
