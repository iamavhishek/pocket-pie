import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/onboarding/onboarding_bloc.dart';
import 'package:expense_manager_final/screens/onboarding/widget/onboarding_top_bar.dart';
import 'package:expense_manager_final/services/db/sources_dao.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/amount_input.dart';
import 'package:expense_manager_final/utils/error_messages.dart';
import 'package:expense_manager_final/widgets/app_text_field.dart';
import 'package:expense_manager_final/widgets/source_type_picker.dart';

/// Step 2: the first source and its opening balance.
class SourceStep extends StatefulWidget {
  const SourceStep({super.key});

  @override
  State<SourceStep> createState() => _SourceStepState();
}

class _SourceStepState extends State<SourceStep> {
  late final TextEditingController _name;
  late final TextEditingController _balance;

  @override
  void initState() {
    super.initState();
    final OnboardingState s = context.read<OnboardingBloc>().state;
    _name = TextEditingController(text: s.sourceName);
    _balance = TextEditingController(
      text: minorToAmountInput(s.openingBalance),
    );
  }

  @override
  void dispose() {
    _name.dispose();
    _balance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final OnboardingBloc bloc = context.read<OnboardingBloc>();
    return BlocBuilder<OnboardingBloc, OnboardingState>(
      builder: (BuildContext context, OnboardingState state) {
        final String? nameError = state.sourceNameMissing
            ? 'Enter a name.'
            : (state.status == OnboardingStatus.failure
                  ? errorMessage(state.error, symbol: state.currencySymbol)
                  : null);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const StepHeading(
              title: 'Where is your money?',
              subtitle: 'Start with one account. You can add more anytime.',
            ),
            FieldLabel(
              label: 'Name',
              error: nameError,
              child: AppTextField(
                controller: _name,
                hint: 'e.g. Cash',
                hasError: nameError != null,
                maxLength: SourcesDao.maxNameLength,
                textCapitalization: TextCapitalization.sentences,
                onChanged: (String v) =>
                    bloc.add(OnboardingEvent.sourceChanged(name: v)),
              ),
            ),
            const SizedBox(height: AppSpace.s3),
            FieldLabel(
              label: 'Type',
              child: SourceTypePicker(
                selected: state.sourceType,
                onChanged: (SourceType t) =>
                    bloc.add(OnboardingEvent.sourceChanged(type: t)),
              ),
            ),
            const SizedBox(height: AppSpace.s3),
            FieldLabel(
              label: 'Opening balance',
              helper: "What's in this account today",
              child: AppTextField(
                controller: _balance,
                hint: '0.00',
                prefix: state.currencySymbol,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: <TextInputFormatter>[AmountInputFormatter()],
                onChanged: (String v) => bloc.add(
                  OnboardingEvent.sourceChanged(
                    openingBalance: parseAmountMinor(v),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
