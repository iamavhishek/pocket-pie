import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/screens/lock/widget/lock_gate.dart';
import 'package:expense_manager_final/blocs/helper/bloc_widget.dart';
import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/services/instance/instance.dart';
import 'package:expense_manager_final/services/instance/instances.dart';
import 'package:expense_manager_final/services/router/router.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final Instance instance = await makeInstance();
  runApp(BlocInjector(instance: instance, child: const MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final GoRouter _router = createRouter();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocSelector<SettingsBloc, SettingsState, ThemePreference>(
      selector: (SettingsState s) => s.theme,
      builder: (BuildContext context, ThemePreference theme) =>
          MaterialApp.router(
            title: 'Expense Manager',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: AppTheme.modeOf(theme),
            routerConfig: _router,
            scaffoldMessengerKey: scaffoldMessengerKey,
            builder: (BuildContext context, Widget? child) =>
                LockGate(child: child ?? const SizedBox.shrink()),
          ),
    );
  }
}
