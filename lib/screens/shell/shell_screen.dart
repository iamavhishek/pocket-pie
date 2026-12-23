import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/helper/refresh.dart';
import 'package:expense_manager_final/blocs/home/home_bloc.dart';
import 'package:expense_manager_final/blocs/source_list/source_list_bloc.dart';
import 'package:expense_manager_final/blocs/transaction_list/transaction_list_bloc.dart';
import 'package:expense_manager_final/widgets/floating_nav_bar.dart';

/// Root tabs with the floating tab bar. Only root screens show it.
/// Refetches a tab's data when it is opened.
class ShellScreen extends StatelessWidget {
  const ShellScreen({super.key, required this.shell});

  final StatefulNavigationShell shell;

  static const List<NavItem> items = <NavItem>[
    (label: 'Home', icon: AppGlyphs.home),
    (label: 'Activity', icon: AppGlyphs.list),
    (label: 'Sources', icon: AppGlyphs.wallet),
    (label: 'Settings', icon: AppGlyphs.gear),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: shell,
      bottomNavigationBar: FloatingNavBar(
        items: items,
        currentIndex: shell.currentIndex,
        onTap: (int i) => _onTab(context, i),
        onAdd: () => openAddTransaction(context),
      ),
    );
  }

  void _onTab(BuildContext context, int index) {
    if (index != shell.currentIndex) {
      switch (index) {
        case 0:
          context.read<HomeBloc>().add(const HomeEvent.fetched());
        case 1:
          context.read<TransactionListBloc>().add(
            const TransactionListEvent.fetched(),
          );
        case 2:
          context.read<SourceListBloc>().add(const SourceListEvent.fetched());
      }
    }
    shell.goBranch(index, initialLocation: index == shell.currentIndex);
  }
}
