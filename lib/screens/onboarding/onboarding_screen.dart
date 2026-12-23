import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:expense_manager_final/widgets/screen_header.dart';
import 'package:expense_manager_final/blocs/helper/refresh.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/onboarding/onboarding_bloc.dart';
import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/repositories/category/category_repo.dart';
import 'package:expense_manager_final/repositories/settings/settings_repo.dart';
import 'package:expense_manager_final/screens/onboarding/widget/categories_step.dart';
import 'package:expense_manager_final/screens/onboarding/widget/currency_step.dart';
import 'package:expense_manager_final/screens/onboarding/widget/onboarding_top_bar.dart';
import 'package:expense_manager_final/screens/onboarding/widget/reminder_step.dart';
import 'package:expense_manager_final/screens/onboarding/widget/source_step.dart';
import 'package:expense_manager_final/screens/onboarding/widget/welcome_step.dart';
import 'package:expense_manager_final/services/router/router_path.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/error_messages.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';

/// First launch: welcome, currency, first source, starter categories,
/// reminder. Everything is saved at the end.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OnboardingBloc>(
      create: (BuildContext context) => OnboardingBloc(
        settingsRepo: context.read<SettingsRepo>(),
        categoryRepo: context.read<CategoryRepo>(),
      ),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatelessWidget {
  const _OnboardingView();

  void _onState(BuildContext context, OnboardingState state) {
    if (state.status == OnboardingStatus.success) {
      context.read<SettingsBloc>().add(const SettingsEvent.fetched());
      // Home, Activity, sources and categories (app-wide, may hold data
      // from before an erase).
      refreshAfterWrite(context);
      context.go(RoutePath.home);
    } else if (state.status == OnboardingStatus.failure &&
        state.step != OnboardingStep.source) {
      showAppSnackBar(
        context,
        errorMessage(state.error, symbol: state.currencySymbol),
        error: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<OnboardingBloc, OnboardingState>(
      listenWhen: (OnboardingState a, OnboardingState b) =>
          a.status != b.status,
      listener: _onState,
      child: BlocBuilder<OnboardingBloc, OnboardingState>(
        buildWhen: (OnboardingState a, OnboardingState b) => a.step != b.step,
        builder: (BuildContext context, OnboardingState state) {
          final OnboardingBloc bloc = context.read<OnboardingBloc>();
          return PopScope(
            canPop: state.step == OnboardingStep.welcome,
            onPopInvokedWithResult: (bool didPop, Object? _) {
              if (!didPop) bloc.add(const OnboardingEvent.backPressed());
            },
            child: Scaffold(
              body: SafeArea(
                child: AnimatedSwitcher(
                  duration: AppDuration.slow,
                  child: KeyedSubtree(
                    key: ValueKey<OnboardingStep>(state.step),
                    child: switch (state.step) {
                      OnboardingStep.welcome => const WelcomeStep(),
                      OnboardingStep.currency => const _StepFrame(
                        child: CurrencyStep(),
                      ),
                      OnboardingStep.source => const _StepFrame(
                        child: SourceStep(),
                      ),
                      OnboardingStep.categories => const _StepFrame(
                        showSkip: true,
                        child: CategoriesStep(),
                      ),
                      OnboardingStep.reminder => const ReminderStep(),
                    },
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Top bar, scrolling step content and a Continue button.
class _StepFrame extends StatelessWidget {
  const _StepFrame({required this.child, this.showSkip = false});

  final Widget child;
  final bool showSkip;

  @override
  Widget build(BuildContext context) {
    final OnboardingBloc bloc = context.read<OnboardingBloc>();
    return Column(
      children: <Widget>[
        OnboardingTopBar(showSkip: showSkip),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSpace.s2,
              AppSpace.s3,
              AppSpace.s2,
              AppSpace.s3,
            ),
            child: child,
          ),
        ),
        StickyFoot(
          child: AppButton(
            label: 'Continue',
            onPressed: () => bloc.add(const OnboardingEvent.nextPressed()),
          ),
        ),
      ],
    );
  }
}
