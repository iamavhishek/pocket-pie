import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/app_banner.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/blocs/settings_mutation/settings_mutation_bloc.dart';
import 'package:expense_manager_final/repositories/settings/settings_repo.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/currencies.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';
import 'package:expense_manager_final/widgets/app_text_field.dart';
import 'package:expense_manager_final/widgets/currency_list.dart';
import 'package:expense_manager_final/widgets/screen_header.dart';

/// Pick the currency symbol. Amounts aren't converted.
class CurrencyScreen extends StatefulWidget {
  const CurrencyScreen({super.key});

  @override
  State<CurrencyScreen> createState() => _CurrencyScreenState();
}

class _CurrencyScreenState extends State<CurrencyScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final String code = context.select(
      (SettingsBloc b) => b.state.settings?.currencyCode ?? 'USD',
    );
    return BlocProvider<SettingsMutationBloc>(
      create: (BuildContext context) =>
          SettingsMutationBloc(repo: context.read<SettingsRepo>()),
      child: BlocListener<SettingsMutationBloc, SettingsMutationState>(
        listener: (BuildContext context, SettingsMutationState s) {
          if (s.status == SettingsMutationStatus.success) {
            context.read<SettingsBloc>().add(const SettingsEvent.fetched());
            context.pop();
          } else if (s.status == SettingsMutationStatus.failure) {
            showAppSnackBar(context, 'Could not save. Try again.', error: true);
          }
        },
        child: Builder(
          builder: (BuildContext context) => Scaffold(
            body: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  const PushHeader(title: 'Currency'),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpace.s2,
                        AppSpace.s1,
                        AppSpace.s2,
                        AppSpace.s4,
                      ),
                      children: <Widget>[
                        AppTextField(
                          hint: 'Search currencies',
                          prefixIcon: AppGlyphs.search,
                          onChanged: (String v) => setState(() => _query = v),
                        ),
                        const SizedBox(height: AppSpace.s2),
                        const AppBanner(
                          danger: false,
                          message:
                              'Changing currency only changes the symbol. '
                              "Amounts aren't converted.",
                        ),
                        const SizedBox(height: AppSpace.s2),
                        CurrencyList(
                          selectedCode: code,
                          query: _query,
                          onSelected: (Currency cur) =>
                              context.read<SettingsMutationBloc>().add(
                                SettingsMutationEvent.currencyChanged(
                                  code: cur.code,
                                  symbol: cur.symbol,
                                ),
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
