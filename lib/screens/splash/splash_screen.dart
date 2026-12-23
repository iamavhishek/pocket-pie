import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/services/router/router_path.dart';
import 'package:expense_manager_final/widgets/empty_state.dart';

/// Waits for settings, then goes to onboarding or Home.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (Duration _) => _route(context.read<SettingsBloc>().state),
    );
  }

  void _route(SettingsState state) {
    if (!mounted || state.status != SettingsStatus.loaded) return;
    context.go(
      state.onboardingComplete ? RoutePath.home : RoutePath.onboarding,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SettingsBloc, SettingsState>(
      listener: (BuildContext context, SettingsState state) => _route(state),
      builder: (BuildContext context, SettingsState state) => Scaffold(
        body: state.status == SettingsStatus.failure
            ? ErrorState(
                onRetry: () => context.read<SettingsBloc>().add(
                  const SettingsEvent.fetched(),
                ),
              )
            : const SizedBox.expand(),
      ),
    );
  }
}
