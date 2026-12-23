import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/skeleton.dart';
import 'package:expense_manager_final/widgets/app_switch.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/backup/backup_bloc.dart';
import 'package:expense_manager_final/blocs/helper/refresh.dart';
import 'package:expense_manager_final/repositories/backup/backup_models.dart';
import 'package:expense_manager_final/repositories/backup/backup_repo.dart';
import 'package:expense_manager_final/screens/backup/widget/backup_status_card.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/widgets/app_banner.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';
import 'package:expense_manager_final/widgets/empty_state.dart';
import 'package:expense_manager_final/widgets/icon_tile.dart';
import 'package:expense_manager_final/widgets/list_row.dart';
import 'package:expense_manager_final/widgets/screen_header.dart';

/// Backup & restore: last backup, Back up now, Restore from file, weekly
/// automatic backup.
class BackupScreen extends StatelessWidget {
  const BackupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<BackupBloc>(
      create: (BuildContext context) =>
          BackupBloc(repo: context.read<BackupRepo>())
            ..add(const BackupEvent.fetched()),
      child: const _BackupView(),
    );
  }
}

class _BackupView extends StatelessWidget {
  const _BackupView();

  Future<void> _confirmRestore(BuildContext context, BackupFile file) async {
    final BackupBloc bloc = context.read<BackupBloc>();
    final bool ok = await showConfirmDialog(
      context,
      title: 'Replace all data?',
      message:
          'Everything in the app now will be replaced with “${file.name}”. '
          'Back up first if you might need it.',
      confirmLabel: 'Restore',
    );
    bloc.add(
      ok
          ? const BackupEvent.restoreConfirmed()
          : const BackupEvent.restoreCancelled(),
    );
  }

  void _onResult(BuildContext context, BackupState s) {
    final BackupBloc bloc = context.read<BackupBloc>();
    switch (s.result) {
      case BackupResult.backedUp:
        final String? path = s.savedPath;
        showAppSnackBar(
          context,
          'Backup saved',
          actionLabel: path == null ? null : 'Share',
          onAction: path == null
              ? null
              : () => bloc.add(BackupEvent.shareRequested(path)),
        );
      case BackupResult.restored:
        refreshAfterDataReplaced(context);
        showAppSnackBar(context, 'Data restored');
      case BackupResult.backupFailed:
        showAppSnackBar(
          context,
          'Could not back up. Check free space and try again.',
          error: true,
        );
      case BackupResult.pickFailed:
        showAppSnackBar(context, 'Could not open that file.', error: true);
      case BackupResult.saveFailed:
        showAppSnackBar(context, 'Could not save. Try again.', error: true);
      case null:
        return;
    }
    bloc.add(const BackupEvent.resultCleared());
  }

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final BackupBloc bloc = context.read<BackupBloc>();
    return MultiBlocListener(
      listeners: <BlocListener<BackupBloc, BackupState>>[
        BlocListener<BackupBloc, BackupState>(
          listenWhen: (BackupState a, BackupState b) =>
              a.pending == null && b.pending != null,
          listener: (BuildContext context, BackupState s) =>
              _confirmRestore(context, s.pending!),
        ),
        BlocListener<BackupBloc, BackupState>(
          listenWhen: (BackupState a, BackupState b) =>
              a.result == null && b.result != null,
          listener: _onResult,
        ),
      ],
      child: Scaffold(
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const PushHeader(title: 'Backup & restore'),
              Expanded(
                child: BlocBuilder<BackupBloc, BackupState>(
                  builder: (BuildContext context, BackupState s) {
                    final BackupInfo? info = s.info;
                    if (info == null) {
                      return s.status == BackupStatus.loadFailed
                          ? ErrorState(
                              onRetry: () =>
                                  bloc.add(const BackupEvent.fetched()),
                            )
                          : const SkeletonBody(
                              label: 'Loading backup details',
                              children: <Widget>[
                                AppCard.flush(child: SkeletonRow(trailing: 0)),
                                SizedBox(height: AppSpace.s2),
                                SkeletonBar(
                                  height: AppSize.control,
                                  radius: AppRadius.full,
                                ),
                                SizedBox(height: AppSpace.s1),
                                SkeletonBar(
                                  height: AppSize.control,
                                  radius: AppRadius.full,
                                ),
                                SizedBox(height: AppSpace.s2),
                                AppCard.flush(child: SkeletonRow(tile: 36)),
                              ],
                            );
                    }
                    final String? failed = s.failedFile;
                    final VoidCallback? backUp = s.busy
                        ? null
                        : () => bloc.add(const BackupEvent.backUpRequested());
                    final VoidCallback? restore = s.busy
                        ? null
                        : () => bloc.add(const BackupEvent.restorePicked());
                    return ListView(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpace.s2,
                        AppSpace.s1,
                        AppSpace.s2,
                        AppSpace.s4,
                      ),
                      children: <Widget>[
                        if (failed != null) ...<Widget>[
                          AppBanner(
                            title: 'Restore failed',
                            message:
                                '“$failed” isn\'t an Expense Manager backup. '
                                'Nothing was changed.',
                          ),
                          const SizedBox(height: AppSpace.s2),
                        ],
                        BackupStatusCard(
                          status: s.status,
                          info: info,
                          done: s.progressDone,
                          total: s.progressTotal,
                        ),
                        const SizedBox(height: AppSpace.s2),
                        if (failed != null) ...<Widget>[
                          AppButton(
                            label: 'Choose another file',
                            icon: AppGlyphs.file,
                            onPressed: restore,
                          ),
                          const SizedBox(height: AppSpace.s1),
                          AppButton(
                            label: 'Back up now',
                            variant: AppButtonVariant.secondary,
                            onPressed: backUp,
                          ),
                        ] else ...<Widget>[
                          // Busy (design: backup-progress): both
                          // disabled, no icons.
                          AppButton(
                            label: 'Back up now',
                            icon: s.busy ? null : AppGlyphs.cloud,
                            onPressed: backUp,
                          ),
                          const SizedBox(height: AppSpace.s1),
                          AppButton(
                            label: 'Restore from file',
                            icon: s.busy ? null : AppGlyphs.file,
                            variant: AppButtonVariant.secondary,
                            onPressed: restore,
                          ),
                        ],
                        if (failed == null && !s.busy) ...<Widget>[
                          const SizedBox(height: AppSpace.s2),
                          AppCard.flush(
                            child: ListRow(
                              leading: IconTile(
                                icon: AppGlyphs.clock,
                                size: 36,
                                tone: (fg: c.brand, bg: c.brandSubtle),
                              ),
                              title: 'Automatic backup',
                              note: 'Weekly, Sunday night',
                              trailing: AppSwitch(
                                label: 'Automatic backup',
                                value: info.autoBackup,
                                onChanged: (bool v) =>
                                    bloc.add(BackupEvent.autoChanged(v)),
                              ),
                              onTap: () => bloc.add(
                                BackupEvent.autoChanged(!info.autoBackup),
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpace.s2),
                          CardNote(
                            context.read<BackupRepo>().backupsVisible
                                ? 'Backups are saved to the Files app on this '
                                      'device. Restoring replaces all current '
                                      'data.'
                                : 'Back up now asks where to save a copy '
                                      '(Downloads, Drive…). Automatic backups '
                                      'stay inside the app. Restoring '
                                      'replaces all current data.',
                          ),
                        ],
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
