import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/helper/refresh.dart';
import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/blocs/transaction_list/transaction_list_bloc.dart';
import 'package:expense_manager_final/screens/activity/widget/activity_filter_bar.dart';
import 'package:expense_manager_final/screens/activity/widget/activity_list.dart';
import 'package:expense_manager_final/screens/activity/widget/activity_skeleton.dart';
import 'package:expense_manager_final/screens/activity/widget/activity_summary.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/router/router_path.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/app_text_field.dart';
import 'package:expense_manager_final/widgets/empty_state.dart';
import 'package:expense_manager_final/widgets/screen_header.dart';

/// Activity tab: search, filters, totals and the day-grouped list.
class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  late final TextEditingController _search;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _search = TextEditingController(
      text: context.read<TransactionListBloc>().state.filter.query ?? '',
    );
  }

  /// Rows swiped away, hidden until the list refetches.
  final Set<int> _hidden = <int>{};

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  TransactionListBloc get _bloc => context.read<TransactionListBloc>();

  void _setFilter(TransactionFilter f) =>
      _bloc.add(TransactionListEvent.filterChanged(f));

  void _onSearch(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      final String q = text.trim();
      _setFilter(_bloc.state.filter.copyWith(query: q.isEmpty ? null : q));
    });
  }

  Future<void> _openFilters() async {
    final TransactionFilter? f = await context.push<TransactionFilter>(
      RoutePath.filters,
      extra: _bloc.state.filter,
    );
    if (f != null && mounted) _setFilter(f);
  }

  void _clearAll() {
    _search.clear();
    _setFilter(const TransactionFilter());
  }

  /// “Nothing matches “coffee” with 2 filters in December. …”
  static String _noMatches(TransactionFilter f) {
    final DateTime? month = ActivityFilterBar.monthOf(f);
    final int count = ActivityFilterBar.countOf(f) - (month == null ? 0 : 1);
    final String where = month == null
        ? ''
        : ' in ${monthLong[month.month - 1]}';
    if (f.query == null) {
      return 'Nothing matches these filters$where. Try a wider range or '
          'clear the filters.';
    }
    final String filters = count == 0
        ? ''
        : ' with $count ${count == 1 ? 'filter' : 'filters'}';
    return 'Nothing matches “${f.query}”$filters$where. Try another word or '
        'clear the filters.';
  }

  Future<void> _delete(int id) async {
    setState(() => _hidden.add(id));
    final bool ok = await deleteTransactionWithUndo(context, id);
    if (!ok && mounted) setState(() => _hidden.remove(id));
  }

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final String symbol = context.select(
      (SettingsBloc b) => b.state.currencySymbol,
    );
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: BlocConsumer<TransactionListBloc, TransactionListState>(
          listenWhen: (TransactionListState a, TransactionListState b) =>
              b.status == TransactionListStatus.loaded &&
              a.transactions != b.transactions,
          listener: (BuildContext context, TransactionListState s) =>
              setState(_hidden.clear),
          builder: (BuildContext context, TransactionListState state) {
            final List<TransactionDetail> rows = state.transactions
                .where(
                  (TransactionDetail d) => !_hidden.contains(d.transaction.id),
                )
                .toList();
            final bool firstLoad =
                state.status == TransactionListStatus.initial ||
                (state.status == TransactionListStatus.loading &&
                    state.transactions.isEmpty);
            return PinnedHeader(
              header: const RootHeader(title: 'Activity'),
              child: RefreshIndicator(
                onRefresh: () async {
                  _bloc.add(const TransactionListEvent.fetched());
                  await _bloc.stream.firstWhere(
                    (TransactionListState s) =>
                        s.status != TransactionListStatus.loading,
                  );
                },
                child: CustomScrollView(
                  slivers: <Widget>[
                    if (!state.isEmpty)
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpace.s2,
                          AppSpace.half,
                          AppSpace.s2,
                          0,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: Row(
                            spacing: AppSpace.s1,
                            children: <Widget>[
                              Expanded(
                                child: AppTextField(
                                  controller: _search,
                                  hint: 'Search notes, categories…',
                                  prefixIcon: AppGlyphs.search,
                                  textInputAction: TextInputAction.search,
                                  onChanged: _onSearch,
                                  suffix: _search.text.isEmpty
                                      ? null
                                      : AppIconButton(
                                          icon: AppGlyphs.close,
                                          iconSize: 16,
                                          tooltip: 'Clear search',
                                          onPressed: () {
                                            _search.clear();
                                            _onSearch('');
                                            setState(() {});
                                          },
                                        ),
                                ),
                              ),
                              FilterButton(
                                count: ActivityFilterBar.countOf(state.filter),
                                onTap: _openFilters,
                              ),
                            ],
                          ),
                        ),
                      ),
                    // Hidden while search results show.
                    if (!state.isEmpty &&
                        !firstLoad &&
                        (state.filter.query == null || rows.isEmpty))
                      SliverPadding(
                        padding: const EdgeInsets.only(top: AppSpace.half),
                        sliver: SliverToBoxAdapter(
                          child: ActivityFilterBar(
                            filter: state.filter,
                            onChanged: _setFilter,
                          ),
                        ),
                      ),
                    if (state.status == TransactionListStatus.failure)
                      SliverToBoxAdapter(
                        child: _MessageCard(
                          child: ErrorState(
                            onRetry: () =>
                                _bloc.add(const TransactionListEvent.fetched()),
                          ),
                        ),
                      )
                    else if (firstLoad)
                      const SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          AppSpace.s2,
                          AppSpace.s1,
                          AppSpace.s2,
                          0,
                        ),
                        sliver: SliverToBoxAdapter(child: ActivitySkeleton()),
                      )
                    else if (state.isEmpty)
                      const SliverToBoxAdapter(
                        child: _MessageCard(
                          child: EmptyState(
                            icon: AppGlyphs.list,
                            title: 'No transactions yet',
                            message:
                                'Tap + to add your first expense, income or '
                                "transfer. They'll show up here, grouped by day.",
                          ),
                        ),
                      )
                    else if (rows.isEmpty)
                      SliverToBoxAdapter(
                        child: _MessageCard(
                          child: EmptyState(
                            icon: AppGlyphs.search,
                            title: 'No matches',
                            tone: c.neutral,
                            message: _noMatches(state.filter),
                            action: AppButton(
                              label: 'Clear filters',
                              variant: AppButtonVariant.tonal,
                              expand: false,
                              onPressed: _clearAll,
                            ),
                          ),
                        ),
                      )
                    else ...<Widget>[
                      if (state.filter.query == null)
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpace.s2,
                            AppSpace.s1,
                            AppSpace.s2,
                            0,
                          ),
                          sliver: SliverToBoxAdapter(
                            child: ActivitySummary(rows: rows, symbol: symbol),
                          ),
                        ),
                      ActivityList(
                        rows: rows,
                        symbol: symbol,
                        onDelete: _delete,
                        query: state.filter.query,
                        grouped:
                            state.filter.query == null &&
                            state.filter.sort != TransactionSort.largest &&
                            state.filter.sort != TransactionSort.smallest,
                      ),
                    ],
                    const SliverToBoxAdapter(
                      child: SizedBox(height: AppSize.navBar + AppSpace.s8),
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

/// Empty, no-match or error message in a card, like the one on Home.
class _MessageCard extends StatelessWidget {
  const _MessageCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(
      AppSpace.s2,
      AppSpace.s1,
      AppSpace.s2,
      0,
    ),
    child: AppCard(child: child),
  );
}
