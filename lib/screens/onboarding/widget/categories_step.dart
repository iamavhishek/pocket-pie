import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/onboarding/onboarding_bloc.dart';
import 'package:expense_manager_final/screens/onboarding/widget/onboarding_top_bar.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/widgets/choice_controls.dart';

/// Step 3 (optional): starter categories as toggle pills.
class CategoriesStep extends StatelessWidget {
  const CategoriesStep({super.key});

  @override
  Widget build(BuildContext context) {
    final OnboardingBloc bloc = context.read<OnboardingBloc>();
    return BlocBuilder<OnboardingBloc, OnboardingState>(
      buildWhen: (OnboardingState a, OnboardingState b) =>
          a.categories != b.categories,
      builder: (BuildContext context, OnboardingState state) {
        Widget group(CategoryKind kind, String title) {
          final List<StarterCategory> all = bloc.starters
              .where((StarterCategory s) => s.kind == kind)
              .toList();
          final int on = all.where(state.isSelected).length;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(left: AppSpace.s1),
                child: Text('$title · $on', style: context.text.label),
              ),
              const SizedBox(height: AppSpace.s1),
              Wrap(
                spacing: AppSpace.s1,
                children: <Widget>[
                  for (final StarterCategory s in all)
                    PillChip(
                      label: s.name,
                      selected: state.isSelected(s),
                      showCheck: true,
                      onTap: () => bloc.add(OnboardingEvent.categoryToggled(s)),
                    ),
                ],
              ),
            ],
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const StepHeading(
              title: 'Pick your categories',
              subtitle:
                  'We picked common ones. Tap to turn any off. Edit them '
                  'later in Settings.',
            ),
            group(CategoryKind.expense, 'Expense'),
            const SizedBox(height: AppSpace.s3),
            group(CategoryKind.income, 'Income'),
          ],
        );
      },
    );
  }
}
