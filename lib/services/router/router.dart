import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/screens/app_lock/app_lock_screen.dart';
import 'package:expense_manager_final/screens/backup/backup_screen.dart';
import 'package:expense_manager_final/screens/activity/activity_screen.dart';
import 'package:expense_manager_final/screens/add_transaction/add_transaction_screen.dart';
import 'package:expense_manager_final/screens/categories/categories_screen.dart';
import 'package:expense_manager_final/screens/currency/currency_screen.dart';
import 'package:expense_manager_final/screens/filters/filters_screen.dart';
import 'package:expense_manager_final/screens/home/home_screen.dart';
import 'package:expense_manager_final/screens/pin_entry/pin_entry_screen.dart';
import 'package:expense_manager_final/screens/onboarding/onboarding_screen.dart';
import 'package:expense_manager_final/screens/settings/settings_screen.dart';
import 'package:expense_manager_final/screens/shell/shell_screen.dart';
import 'package:expense_manager_final/screens/source_detail/source_detail_screen.dart';
import 'package:expense_manager_final/screens/sources/sources_screen.dart';
import 'package:expense_manager_final/screens/splash/splash_screen.dart';
import 'package:expense_manager_final/screens/transaction_detail/transaction_detail_screen.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/router/router_path.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

/// App-wide messenger, so snackbars can be dismissed on navigation.
final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>(debugLabel: 'messenger');

/// Hides the current snackbar when a screen is pushed, so it can't cover
/// the new screen's buttons.
class _SnackBarObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (route is PageRoute<dynamic>) {
      scaffoldMessengerKey.currentState?.hideCurrentSnackBar();
    }
  }
}

/// Builds the app router. Create once (not in `build`).
///
/// The splash screen waits for settings, then goes to onboarding or home.
/// Tabs keep their state in an indexed stack; pushed screens use the root
/// navigator so the tab bar hides.
GoRouter createRouter() => GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: RoutePath.splash,
  observers: <NavigatorObserver>[_SnackBarObserver()],
  routes: <RouteBase>[
    GoRoute(
      path: RoutePath.splash,
      builder: (BuildContext context, GoRouterState state) =>
          const SplashScreen(),
    ),
    GoRoute(
      path: RoutePath.onboarding,
      builder: (BuildContext context, GoRouterState state) =>
          const OnboardingScreen(),
    ),
    GoRoute(
      path: RoutePath.add,
      parentNavigatorKey: rootNavigatorKey,
      pageBuilder: (BuildContext context, GoRouterState state) =>
          MaterialPage<bool>(
            fullscreenDialog: true,
            child: AddTransactionScreen(
              type: AddTransactionScreen.typeFrom(
                state.uri.queryParameters['type'],
              ),
              sourceId: int.tryParse(state.uri.queryParameters['source'] ?? ''),
              copyOfId: int.tryParse(state.uri.queryParameters['copy'] ?? ''),
            ),
          ),
    ),
    GoRoute(
      path: RoutePath.source,
      parentNavigatorKey: rootNavigatorKey,
      builder: (BuildContext context, GoRouterState state) =>
          SourceDetailScreen(id: int.parse(state.pathParameters['id']!)),
    ),
    GoRoute(
      path: RoutePath.categories,
      parentNavigatorKey: rootNavigatorKey,
      builder: (BuildContext context, GoRouterState state) =>
          const CategoriesScreen(),
    ),
    GoRoute(
      path: RoutePath.currency,
      parentNavigatorKey: rootNavigatorKey,
      builder: (BuildContext context, GoRouterState state) =>
          const CurrencyScreen(),
    ),
    GoRoute(
      path: RoutePath.appLock,
      parentNavigatorKey: rootNavigatorKey,
      builder: (BuildContext context, GoRouterState state) =>
          const AppLockScreen(),
    ),
    GoRoute(
      path: RoutePath.backup,
      parentNavigatorKey: rootNavigatorKey,
      builder: (BuildContext context, GoRouterState state) =>
          const BackupScreen(),
    ),
    GoRoute(
      path: RoutePath.pin,
      parentNavigatorKey: rootNavigatorKey,
      pageBuilder: (BuildContext context, GoRouterState state) =>
          MaterialPage<String>(
            fullscreenDialog: true,
            child: PinEntryScreen(
              mode: PinEntryScreen.modeFrom(state.uri.queryParameters['mode']),
              title: state.uri.queryParameters['title'],
            ),
          ),
    ),
    GoRoute(
      path: RoutePath.filters,
      parentNavigatorKey: rootNavigatorKey,
      builder: (BuildContext context, GoRouterState state) => FiltersScreen(
        initial: state.extra is TransactionFilter
            ? state.extra! as TransactionFilter
            : const TransactionFilter(),
      ),
    ),
    GoRoute(
      path: RoutePath.transaction,
      parentNavigatorKey: rootNavigatorKey,
      builder: (BuildContext context, GoRouterState state) =>
          TransactionDetailScreen(id: int.parse(state.pathParameters['id']!)),
    ),
    GoRoute(
      path: RoutePath.transactionEdit,
      parentNavigatorKey: rootNavigatorKey,
      builder: (BuildContext context, GoRouterState state) =>
          AddTransactionScreen(editId: int.parse(state.pathParameters['id']!)),
    ),
    StatefulShellRoute.indexedStack(
      builder: (
        BuildContext context,
        GoRouterState state,
        StatefulNavigationShell shell,
      ) => ShellScreen(shell: shell),
      branches: <StatefulShellBranch>[
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: RoutePath.home,
              builder: (BuildContext context, GoRouterState state) =>
                  const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: RoutePath.activity,
              builder: (BuildContext context, GoRouterState state) =>
                  const ActivityScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: RoutePath.sources,
              builder: (BuildContext context, GoRouterState state) =>
                  const SourcesScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: RoutePath.settings,
              builder: (BuildContext context, GoRouterState state) =>
                  const SettingsScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
