import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/list_row.dart';
import 'package:expense_manager_final/widgets/hero_card.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/helper/refresh.dart';
import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/blocs/source_list/source_list_bloc.dart';
import 'package:expense_manager_final/screens/sources/widget/remove_source.dart';
import 'package:expense_manager_final/screens/sources/widget/source_sheet.dart';
import 'package:expense_manager_final/screens/sources/widget/source_tile.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/router/router_path.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';
import 'package:expense_manager_final/widgets/empty_state.dart';
import 'package:expense_manager_final/widgets/screen_header.dart';

/// Sources tab: net worth, Transfer / Add source, and every source with
/// its balance. Swipe left or long-press a source to remove it.
class SourcesScreen extends StatelessWidget {
  const SourcesScreen({super.key});

  static Future<void> addSource(BuildContext context) async {
    final int? id = await showSourceSheet(context);
    if (id != null && context.mounted) {
      refreshAfterWrite(context);
      showAppSnackBar(context, 'Source added');
    }
  }

  @override
  Widget build(BuildContext context) {
    final String symbol = context.select(
      (SettingsBloc b) => b.state.currencySymbol,
    );
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<SourceListBloc, SourceListState>(
          builder: (BuildContext context, SourceListState state) {
            return PinnedHeader(
              header: const RootHeader(title: 'Sources'),
              child: RefreshIndicator(
                onRefresh: () async {
                  final SourceListBloc bloc = context.read<SourceListBloc>()
                    ..add(const SourceListEvent.fetched());
                  await bloc.stream.firstWhere(
                    (SourceListState s) => s.status != SourceListStatus.loading,
                  );
                },
                child: ListView(
                  padding: const EdgeInsets.only(
                    bottom: AppSize.navBar + AppSpace.s8,
                  ),
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpace.s2,
                        AppSpace.half,
                        AppSpace.s2,
                        0,
                      ),
                      child: state.status == SourceListStatus.failure
                          ? ErrorState(
                              onRetry: () => context.read<SourceListBloc>().add(
                                const SourceListEvent.fetched(),
                              ),
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: <Widget>[
                                NetWorthCard(
                                  total: state.totalBalance,
                                  count: state.sources.length,
                                  symbol: symbol,
                                  onTransfer: () => openAddTransaction(
                                    context,
                                    type: 'transfer',
                                  ),
                                  onAdd: () => addSource(context),
                                ),
                                const SizedBox(height: AppSpace.s2),
                                AppCard.flush(
                                  child: Column(
                                    children: <Widget>[
                                      for (final SourceWithBalance s
                                          in state.sources)
                                        SourceTile(
                                          source: s,
                                          symbol: symbol,
                                          onTap: () => context.push<void>(
                                            RoutePath.sourceFor(s.source.id),
                                          ),
                                          onRemove: () =>
                                              removeSource(context, s),
                                        ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: AppSpace.s2),
                                const CardNote(
                                  'Swipe left or long-press a source to '
                                  'remove it. Past transactions are kept.',
                                ),
                              ],
                            ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Dark card with the total of all sources and two actions.
class NetWorthCard extends StatelessWidget {
  const NetWorthCard({
    super.key,
    required this.total,
    required this.count,
    required this.symbol,
    required this.onTransfer,
    required this.onAdd,
  });

  final int total;
  final int count;
  final String symbol;
  final VoidCallback onTransfer;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return HeroCard(
      children: <Widget>[
        HeroAmount(
          label: 'Net worth · $count ${count == 1 ? 'source' : 'sources'}',
          amount: total,
          symbol: symbol,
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
              icon: AppGlyphs.plusCircle,
              label: 'Add source',
              semantics: 'Add source',
              onTap: onAdd,
            ),
          ],
        ),
      ],
    );
  }
}
