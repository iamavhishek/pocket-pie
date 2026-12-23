import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/app_switch.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/category_list/category_list_bloc.dart';
import 'package:expense_manager_final/blocs/helper/refresh.dart';
import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/blocs/settings_mutation/settings_mutation_bloc.dart';
import 'package:expense_manager_final/repositories/settings/settings_repo.dart';
import 'package:expense_manager_final/screens/settings/widget/appearance_sheet.dart';
import 'package:expense_manager_final/screens/settings/widget/erase_dialog.dart';
import 'package:expense_manager_final/screens/settings/widget/export_sheet.dart';
import 'package:expense_manager_final/screens/settings/widget/reminder_sheet.dart';
import 'package:expense_manager_final/screens/settings/widget/profile_card.dart';
import 'package:expense_manager_final/screens/settings/widget/profile_sheet.dart';
import 'package:expense_manager_final/screens/settings/widget/settings_group.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/services/router/router_path.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';
import 'package:expense_manager_final/widgets/icon_tile.dart';
import 'package:expense_manager_final/widgets/list_row.dart';
import 'package:expense_manager_final/widgets/screen_header.dart';

/// Settings tab: categories, currency, appearance, reminder, data.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SettingsMutationBloc>(
      create: (BuildContext context) =>
          SettingsMutationBloc(repo: context.read<SettingsRepo>()),
      child: const _SettingsView(),
    );
  }
}

class _SettingsView extends StatelessWidget {
  const _SettingsView();

  static String themeLabel(ThemePreference t) => switch (t) {
    ThemePreference.system => 'System',
    ThemePreference.light => 'Light',
    ThemePreference.dark => 'Dark',
  };

  void _onResult(BuildContext context, SettingsMutationState s) {
    if (s.status == SettingsMutationStatus.failure) {
      showAppSnackBar(context, 'Could not save. Try again.', error: true);
    }
    if (s.status != SettingsMutationStatus.success) return;
    if (s.action == SettingsMutationAction.reminderDenied) {
      showAppSnackBar(
        context,
        'Allow notifications for Expense Manager in your phone settings '
        'to get reminders.',
        error: true,
      );
    }
    context.read<SettingsBloc>().add(const SettingsEvent.fetched());
    if (s.action == SettingsMutationAction.erased) {
      refreshAfterDataReplaced(context);
      context.go(RoutePath.onboarding);
    }
    context.read<SettingsMutationBloc>().add(
      const SettingsMutationEvent.resultCleared(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final SettingsEntry? s = context.select(
      (SettingsBloc b) => b.state.settings,
    );
    final int categoryCount = context.select(
      (CategoryListBloc b) => b.state.expense.length + b.state.income.length,
    );
    final SettingsMutationBloc mutation = context.read<SettingsMutationBloc>();
    return BlocListener<SettingsMutationBloc, SettingsMutationState>(
      listener: _onResult,
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: PinnedHeader(
            header: const RootHeader(title: 'Settings'),
            child: ListView(
              padding: const EdgeInsets.only(
                bottom: AppSize.navBar + AppSpace.s8,
              ),
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpace.s2),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      const SizedBox(height: AppSpace.s1),
                      ProfileCard(
                        name: s?.profileName,
                        email: s?.profileEmail,
                        onTap: () async {
                          final bool saved = await showProfileSheet(
                            context,
                            name: s?.profileName ?? '',
                            email: s?.profileEmail ?? '',
                          );
                          if (saved && context.mounted) {
                            context.read<SettingsBloc>().add(
                              const SettingsEvent.fetched(),
                            );
                          }
                        },
                      ),
                      SettingsGroup(
                        title: 'Manage',
                        children: <Widget>[
                          ListRow(
                            leading: IconTile(
                              icon: AppGlyphs.tag,
                              size: 36,
                              tone: c.category(1),
                            ),
                            title: 'Categories',
                            trailing: RowChevron(value: '$categoryCount'),
                            onTap: () =>
                                context.push<void>(RoutePath.categories),
                          ),
                          ListRow(
                            leading: IconTile(
                              icon: AppGlyphs.coin,
                              size: 36,
                              tone: c.successTone,
                            ),
                            title: 'Currency',
                            trailing: RowChevron(value: s?.currencyCode),
                            onTap: () => context.push<void>(RoutePath.currency),
                          ),
                        ],
                      ),
                      SettingsGroup(
                        title: 'Preferences',
                        children: <Widget>[
                          ListRow(
                            leading: IconTile(
                              icon: AppGlyphs.moon,
                              size: 36,
                              tone: c.neutral,
                            ),
                            title: 'Appearance',
                            trailing: RowChevron(
                              value: themeLabel(
                                s?.themePreference ?? ThemePreference.system,
                              ),
                            ),
                            onTap: () => showAppearanceSheet(
                              context,
                              current:
                                  s?.themePreference ?? ThemePreference.system,
                              onChanged: (ThemePreference t) => mutation.add(
                                SettingsMutationEvent.themeChanged(t),
                              ),
                            ),
                          ),
                          ListRow(
                            leading: IconTile(
                              icon: AppGlyphs.bell,
                              size: 36,
                              tone: c.category(2),
                            ),
                            title: 'Daily reminder',
                            note: s != null && s.reminderEnabled
                                ? formatMinutes(s.reminderMinutes)
                                : null,
                            trailing: AppSwitch(
                              label: 'Daily reminder',
                              value: s?.reminderEnabled ?? false,
                              onChanged: s == null
                                  ? null
                                  : (bool on) => mutation.add(
                                      SettingsMutationEvent.reminderChanged(
                                        enabled: on,
                                        minutes: s.reminderMinutes,
                                      ),
                                    ),
                            ),
                            onTap: () => showReminderSheet(
                              context,
                              enabled: s?.reminderEnabled ?? false,
                              minutes: s?.reminderMinutes ?? 1200,
                              onChanged: (bool on, int minutes) => mutation.add(
                                SettingsMutationEvent.reminderChanged(
                                  enabled: on,
                                  minutes: minutes,
                                ),
                              ),
                            ),
                          ),
                          ListRow(
                            leading: IconTile(
                              icon: AppGlyphs.lock,
                              size: 36,
                              tone: c.brandTone,
                            ),
                            title: 'App lock',
                            trailing: const RowChevron(),
                            onTap: () => context.push<void>(RoutePath.appLock),
                          ),
                        ],
                      ),
                      SettingsGroup(
                        title: 'Data',
                        children: <Widget>[
                          ListRow(
                            leading: IconTile(
                              icon: AppGlyphs.export,
                              size: 36,
                              tone: c.category(3),
                            ),
                            title: 'Export to CSV',
                            trailing: const RowChevron(),
                            onTap: () => showExportSheet(context),
                          ),
                          ListRow(
                            leading: IconTile(
                              icon: AppGlyphs.cloud,
                              size: 36,
                              tone: c.brandTone,
                            ),
                            title: 'Backup & restore',
                            trailing: const RowChevron(),
                            onTap: () async {
                              await context.push<void>(RoutePath.backup);
                              if (context.mounted) {
                                context.read<SettingsBloc>().add(
                                  const SettingsEvent.fetched(),
                                );
                              }
                            },
                          ),
                          ListRow(
                            leading: IconTile(
                              icon: AppGlyphs.trash,
                              size: 36,
                              tone: (fg: c.danger, bg: c.dangerSubtle),
                            ),
                            title: 'Erase all data',
                            titleColor: c.danger,
                            onTap: () async {
                              if (await showEraseDialog(context)) {
                                mutation.add(
                                  const SettingsMutationEvent.eraseAllRequested(),
                                );
                              }
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpace.s2),
                      Text(
                        'Expense Manager v1.0.0',
                        textAlign: TextAlign.center,
                        style: context.text.caption.copyWith(
                          color: c.textSecondary,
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
    );
  }
}
