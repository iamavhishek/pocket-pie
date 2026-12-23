import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/onboarding/onboarding_bloc.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/widgets/app_button.dart';

/// Back, step dots and an optional Skip.
class OnboardingTopBar extends StatelessWidget {
  const OnboardingTopBar({super.key, this.showSkip = false});

  final bool showSkip;

  @override
  Widget build(BuildContext context) {
    final OnboardingBloc bloc = context.read<OnboardingBloc>();
    final OnboardingState state = bloc.state;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.s1,
        AppSpace.s1,
        AppSpace.s1,
        0,
      ),
      child: SizedBox(
        height: AppSize.appBar,
        child: Row(
          children: <Widget>[
            AppIconButton(
              icon: AppGlyphs.back,
              tooltip: 'Back',
              onPressed: () => bloc.add(const OnboardingEvent.backPressed()),
            ),
            Expanded(
              child: Semantics(
                label: 'Step ${state.stepNumber} of ${state.stepCount}',
                child: _StepDots(
                  current: state.stepNumber,
                  count: state.stepCount,
                ),
              ),
            ),
            SizedBox(
              width: AppSize.control,
              child: showSkip
                  ? AppLink(
                      label: 'Skip',
                      onPressed: () =>
                          bloc.add(const OnboardingEvent.nextPressed()),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _StepDots extends StatelessWidget {
  const _StepDots({required this.current, required this.count});

  final int current;
  final int count;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        for (int i = 1; i <= count; i++)
          AnimatedContainer(
            duration: AppDuration.base,
            margin: const EdgeInsets.symmetric(horizontal: AppSpace.half),
            width: i == current ? AppSpace.s3 : AppSpace.s1,
            height: AppSpace.s1,
            decoration: BoxDecoration(
              color: i <= current
                  ? c.textPrimary
                  : c.borderStrong.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(AppRadius.full),
            ),
          ),
      ],
    );
  }
}

/// Step title and subtitle.
class StepHeading extends StatelessWidget {
  const StepHeading({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(title, style: context.text.h2Bold),
        const SizedBox(height: AppSpace.s1),
        Text(
          subtitle,
          style: context.text.bodySm.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
        const SizedBox(height: AppSpace.s3),
      ],
    );
  }
}
