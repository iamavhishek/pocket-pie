import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/skeleton.dart';
import 'package:expense_manager_final/widgets/app_switch.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/app_lock/app_lock_bloc.dart';
import 'package:expense_manager_final/blocs/app_lock_settings/app_lock_settings_bloc.dart';
import 'package:expense_manager_final/repositories/app_lock/app_lock_models.dart';
import 'package:expense_manager_final/repositories/app_lock/app_lock_repo.dart';
import 'package:expense_manager_final/services/router/router_path.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';
import 'package:expense_manager_final/widgets/empty_state.dart';
import 'package:expense_manager_final/widgets/icon_tile.dart';
import 'package:expense_manager_final/widgets/list_row.dart';
import 'package:expense_manager_final/widgets/option_sheet.dart';
import 'package:expense_manager_final/widgets/screen_header.dart';

/// App lock settings: on/off, Face ID, lock delay, change PIN.
class AppLockScreen extends StatelessWidget {
  const AppLockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AppLockSettingsBloc>(
      create: (BuildContext context) =>
          AppLockSettingsBloc(repo: context.read<AppLockRepo>())
            ..add(const AppLockSettingsEvent.fetched()),
      child: const _AppLockView(),
    );
  }
}

class _AppLockView extends StatelessWidget {
  const _AppLockView();

  static const List<SheetOption<int>> lockAfterOptions = <SheetOption<int>>[
    (value: 0, label: 'Immediately'),
    (value: 60, label: '1 minute'),
    (value: 300, label: '5 minutes'),
    (value: 900, label: '15 minutes'),
  ];

  static String lockAfterLabel(int seconds) => lockAfterOptions
      .firstWhere(
        (SheetOption<int> o) => o.value == seconds,
        orElse: () => (value: seconds, label: '${seconds ~/ 60} minutes'),
      )
      .label;

  void _onState(BuildContext context, AppLockSettingsState s) {
    if (s.status == AppLockSettingsStatus.failure) {
      showAppSnackBar(context, 'Could not save. Try again.', error: true);
      return;
    }
    final AppLockSettingsAction? action = s.action;
    if (action == null) return;
    context.read<AppLockBloc>().add(const AppLockEvent.configRefreshed());
    final String? message = switch (action) {
      AppLockSettingsAction.enabled => 'App lock is on',
      AppLockSettingsAction.disabled => 'App lock is off',
      AppLockSettingsAction.pinChanged => 'PIN changed',
      AppLockSettingsAction.changed => null,
    };
    if (message != null) showAppSnackBar(context, message);
  }

  Future<void> _toggle(BuildContext context, bool on) async {
    final AppLockSettingsBloc bloc = context.read<AppLockSettingsBloc>();
    final String? pin = await context.push<String>(
      RoutePath.pinFor(verify: !on, title: 'App lock'),
    );
    if (pin == null) return;
    bloc.add(
      on
          ? AppLockSettingsEvent.enabled(pin)
          : const AppLockSettingsEvent.disabled(),
    );
  }

  Future<void> _changePin(BuildContext context) async {
    final AppLockSettingsBloc bloc = context.read<AppLockSettingsBloc>();
    final String? current = await context.push<String>(
      RoutePath.pinFor(verify: true, title: 'Change PIN'),
    );
    if (current == null || !context.mounted) return;
    final String? pin = await context.push<String>(
      RoutePath.pinFor(verify: false, title: 'Change PIN'),
    );
    if (pin != null) bloc.add(AppLockSettingsEvent.pinChanged(pin));
  }

  Future<void> _unlockWith(BuildContext context, AppLockConfig config) async {
    final AppLockSettingsBloc bloc = context.read<AppLockSettingsBloc>();
    final bool? biometric = await showOptionSheet<bool>(
      context,
      title: 'Unlock with',
      current: config.biometric,
      options: <SheetOption<bool>>[
        (value: true, label: '${config.biometricLabel} or PIN'),
        (value: false, label: 'PIN only'),
      ],
    );
    if (biometric != null && biometric != config.biometric) {
      bloc.add(AppLockSettingsEvent.biometricChanged(biometric));
    }
  }

  Future<void> _lockAfter(BuildContext context, AppLockConfig config) async {
    final AppLockSettingsBloc bloc = context.read<AppLockSettingsBloc>();
    final int? seconds = await showOptionSheet<int>(
      context,
      title: 'Lock after',
      current: config.lockAfterSeconds,
      options: lockAfterOptions,
      note: 'How long the app can be in the background before it locks.',
    );
    if (seconds != null && seconds != config.lockAfterSeconds) {
      bloc.add(AppLockSettingsEvent.lockAfterChanged(seconds));
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return BlocListener<AppLockSettingsBloc, AppLockSettingsState>(
      listenWhen: (AppLockSettingsState a, AppLockSettingsState b) =>
          a.status != b.status && b.status != AppLockSettingsStatus.saving,
      listener: _onState,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const PushHeader(title: 'App lock'),
              Expanded(
                child: BlocBuilder<AppLockSettingsBloc, AppLockSettingsState>(
                  builder: (BuildContext context, AppLockSettingsState s) {
                    final AppLockConfig? config = s.config;
                    if (config == null) {
                      return s.status == AppLockSettingsStatus.failure
                          ? ErrorState(
                              onRetry: () => context
                                  .read<AppLockSettingsBloc>()
                                  .add(const AppLockSettingsEvent.fetched()),
                            )
                          : const SkeletonBody(
                              label: 'Loading app lock settings',
                              children: <Widget>[
                                AppCard.flush(
                                  child: SkeletonRow(tile: 36, twoLines: false),
                                ),
                              ],
                            );
                    }
                    final bool saving =
                        s.status == AppLockSettingsStatus.saving;
                    return ListView(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpace.s2,
                        AppSpace.s1,
                        AppSpace.s2,
                        AppSpace.s4,
                      ),
                      children: <Widget>[
                        AppCard.flush(
                          child: Column(
                            children: <Widget>[
                              ListRow(
                                leading: IconTile(
                                  icon: AppGlyphs.lock,
                                  size: 36,
                                  tone: (fg: c.brand, bg: c.brandSubtle),
                                ),
                                title: 'Require unlock',
                                trailing: AppSwitch(
                                  label: 'Require unlock',
                                  value: config.enabled,
                                  onChanged: saving
                                      ? null
                                      : (bool v) => _toggle(context, v),
                                ),
                                onTap: saving
                                    ? null
                                    : () => _toggle(context, !config.enabled),
                              ),
                              if (config.enabled) ...<Widget>[
                                if (config.biometricAvailable)
                                  ListRow(
                                    leading: IconTile(
                                      icon: AppGlyphs.user,
                                      size: 36,
                                      tone: c.neutral,
                                    ),
                                    title: 'Unlock with',
                                    trailing: RowChevron(
                                      value: config.biometric
                                          ? config.biometricLabel
                                          : 'PIN only',
                                    ),
                                    onTap: () => _unlockWith(context, config),
                                  ),
                                ListRow(
                                  leading: IconTile(
                                    icon: AppGlyphs.clock,
                                    size: 36,
                                    tone: c.neutral,
                                  ),
                                  title: 'Lock after',
                                  trailing: RowChevron(
                                    value: lockAfterLabel(
                                      config.lockAfterSeconds,
                                    ),
                                  ),
                                  onTap: () => _lockAfter(context, config),
                                ),
                                ListRow(
                                  leading: IconTile(
                                    icon: AppGlyphs.key,
                                    size: 36,
                                    tone: c.neutral,
                                  ),
                                  title: 'Change PIN',
                                  trailing: const RowChevron(),
                                  onTap: () => _changePin(context),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpace.s2),
                        CardNote(
                          config.biometricAvailable
                              ? 'If ${config.biometricLabel} fails, you can '
                                    'always unlock with your 4-digit PIN. '
                                    'Forgetting the PIN means erasing the app.'
                              : 'Unlock with your 4-digit PIN. Forgetting the '
                                    'PIN means erasing the app.',
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
