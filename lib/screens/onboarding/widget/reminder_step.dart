import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/onboarding/onboarding_bloc.dart';
import 'package:expense_manager_final/screens/onboarding/widget/onboarding_top_bar.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/app_text_field.dart';
import 'package:expense_manager_final/widgets/icon_tile.dart';

/// Step 4: daily reminder time, then finish.
class ReminderStep extends StatelessWidget {
  const ReminderStep({super.key});

  Future<void> _pickTime(BuildContext context, int minutes) async {
    final OnboardingBloc bloc = context.read<OnboardingBloc>();
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
    );
    if (picked == null) return;
    bloc.add(
      OnboardingEvent.reminderChanged(
        enabled: true,
        minutes: picked.hour * 60 + picked.minute,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final OnboardingBloc bloc = context.read<OnboardingBloc>();
    return BlocBuilder<OnboardingBloc, OnboardingState>(
      builder: (BuildContext context, OnboardingState state) {
        final bool saving = state.status == OnboardingStatus.saving;
        return Column(
          children: <Widget>[
            const OnboardingTopBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpace.s2,
                  AppSpace.s3,
                  AppSpace.s2,
                  AppSpace.s2,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    const SizedBox(height: AppSpace.s6),
                    Center(
                      child: IconTile(
                        icon: AppGlyphs.bell,
                        tone: c.category(2),
                        size: 96,
                      ),
                    ),
                    const SizedBox(height: AppSpace.s2),
                    Text(
                      'Want a daily nudge?',
                      textAlign: TextAlign.center,
                      style: context.text.h2Bold,
                    ),
                    const SizedBox(height: AppSpace.s2),
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 280),
                        child: Text(
                          'One reminder in the evening to log what you spent. '
                          'No other notifications.',
                          textAlign: TextAlign.center,
                          style: context.text.body.copyWith(
                            color: c.textSecondary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpace.s4 + AppSpace.s3),
                    FieldLabel(
                      label: 'Remind me at',
                      child: PickerField(
                        icon: AppGlyphs.clock,
                        label: formatMinutes(state.reminderMinutes),
                        onTap: saving
                            ? null
                            : () => _pickTime(context, state.reminderMinutes),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpace.s2,
                AppSpace.s2,
                AppSpace.s2,
                AppSpace.s4,
              ),
              child: Column(
                children: <Widget>[
                  AppButton(
                    label: 'Turn on reminders',
                    loading: saving && state.reminderEnabled,
                    onPressed: saving
                        ? null
                        : () {
                            bloc
                              ..add(
                                const OnboardingEvent.reminderChanged(
                                  enabled: true,
                                ),
                              )
                              ..add(const OnboardingEvent.finished());
                          },
                  ),
                  const SizedBox(height: AppSpace.s1),
                  AppButton(
                    label: 'Not now',
                    variant: AppButtonVariant.plain,
                    loading: saving && !state.reminderEnabled,
                    onPressed: saving
                        ? null
                        : () {
                            bloc
                              ..add(
                                const OnboardingEvent.reminderChanged(
                                  enabled: false,
                                ),
                              )
                              ..add(const OnboardingEvent.finished());
                          },
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
