import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/helper/refresh.dart';
import 'package:expense_manager_final/blocs/home/home_bloc.dart';
import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/screens/home/widget/balance_hero.dart';
import 'package:expense_manager_final/screens/home/widget/cash_flow_card.dart';
import 'package:expense_manager_final/screens/home/widget/home_skeleton.dart';
import 'package:expense_manager_final/screens/home/widget/month_sheet.dart';
import 'package:expense_manager_final/screens/home/widget/recent_section.dart';
import 'package:expense_manager_final/screens/home/widget/spending_card.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/choice_controls.dart';
import 'package:expense_manager_final/widgets/empty_state.dart';
import 'package:expense_manager_final/widgets/screen_header.dart';

/// Home tab: balance, month totals, spending donut, cash flow and recent.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static String _greeting(DateTime now) => now.hour < 12
      ? 'Good morning'
      : (now.hour < 18 ? 'Good afternoon' : 'Good evening');

  @override
  Widget build(BuildContext context) {
    final String symbol = context.select(
      (SettingsBloc b) => b.state.currencySymbol,
    );
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (BuildContext context, HomeState state) {
            final DateTime month = state.month ?? DateTime.now();
            return PinnedHeader(
              header: RootHeader(
                eyebrow: _greeting(DateTime.now()),
                title: 'Overview',
                trailing: PillChip(
                  icon: AppGlyphs.calendar,
                  label: formatMonthYear(month),
                  trailing: AppGlyphs.chevronDown,
                  selected: false,
                  onTap: () async {
                    final HomeBloc bloc = context.read<HomeBloc>();
                    final DateTime? m = await pickMonth(context, month);
                    if (m != null) bloc.add(HomeEvent.monthChanged(m));
                  },
                ),
              ),
              child: RefreshIndicator(
                onRefresh: () async {
                  final HomeBloc bloc = context.read<HomeBloc>()
                    ..add(const HomeEvent.fetched());
                  await bloc.stream.firstWhere(
                    (HomeState s) => s.status != HomeStatus.loading,
                  );
                },
                child: ListView(
                  padding: const EdgeInsets.only(
                    bottom: AppSpace.s8 + AppSize.navBar + AppSpace.s4,
                  ),
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpace.s2,
                        AppSpace.half,
                        AppSpace.s2,
                        0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          if (state.status == HomeStatus.failure)
                            ErrorState(
                              onRetry: () => context.read<HomeBloc>().add(
                                const HomeEvent.fetched(),
                              ),
                            )
                          else if (state.isFirstLoad)
                            const HomeSkeleton()
                          else ...<Widget>[
                            BalanceHero(state: state, symbol: symbol),
                            const SizedBox(height: AppSpace.s2),
                            if (state.isEmpty)
                              AppCard(
                                child: EmptyState(
                                  icon: AppGlyphs.chart,
                                  title: 'No spending yet',
                                  message:
                                      'Your categories and cash flow show up here '
                                      'after your first expense.',
                                  action: AppButton(
                                    label: 'Add first expense',
                                    icon: AppGlyphs.add,
                                    variant: AppButtonVariant.tonal,
                                    expand: false,
                                    onPressed: () =>
                                        openAddTransaction(context),
                                  ),
                                ),
                              )
                            else ...<Widget>[
                              SpendingCard(state: state, symbol: symbol),
                              const SizedBox(height: AppSpace.s2),
                              CashFlowCard(state: state, symbol: symbol),
                              // 16, less 8 of the link's taller hit area.
                              const SizedBox(height: AppSpace.s1),
                              RecentSection(state: state, symbol: symbol),
                            ],
                          ],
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
