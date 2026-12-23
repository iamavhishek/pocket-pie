import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/widgets/app_text_field.dart';
import 'package:expense_manager_final/blocs/onboarding/onboarding_bloc.dart';
import 'package:expense_manager_final/screens/onboarding/widget/onboarding_top_bar.dart';
import 'package:expense_manager_final/utils/currencies.dart';
import 'package:expense_manager_final/widgets/currency_list.dart';

/// Step 1: pick the currency symbol.
class CurrencyStep extends StatefulWidget {
  const CurrencyStep({super.key});

  @override
  State<CurrencyStep> createState() => _CurrencyStepState();
}

class _CurrencyStepState extends State<CurrencyStep> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const StepHeading(
          title: 'Choose your currency',
          subtitle:
              'Used for every amount. You can change it later in Settings.',
        ),
        AppTextField(
          hint: 'Search currencies',
          prefixIcon: AppGlyphs.search,
          onChanged: (String v) => setState(() => _query = v),
        ),
        const SizedBox(height: AppSpace.s3),
        BlocSelector<OnboardingBloc, OnboardingState, String>(
          selector: (OnboardingState s) => s.currencyCode,
          builder: (BuildContext context, String code) => CurrencyList(
            selectedCode: code,
            query: _query,
            onSelected: (Currency c) => context.read<OnboardingBloc>().add(
              OnboardingEvent.currencyPicked(code: c.code, symbol: c.symbol),
            ),
          ),
        ),
      ],
    );
  }
}
