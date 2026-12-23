import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/backup/backup_bloc.dart';
import 'package:expense_manager_final/repositories/backup/backup_models.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/icon_tile.dart';

/// "Last backup" card, or "Backing up…" / "Restoring…" with a bar while
/// busy.
class BackupStatusCard extends StatelessWidget {
  const BackupStatusCard({
    super.key,
    required this.status,
    required this.info,
    this.done = 0,
    this.total = 0,
  });

  final BackupStatus status;
  final BackupInfo info;

  /// Backup progress in transactions.
  final int done;
  final int total;

  static String _count(int n) => n == 1 ? '1 transaction' : '$n transactions';

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final bool busy =
        status == BackupStatus.backingUp || status == BackupStatus.restoring;
    final DateTime? last = info.lastBackupAt;
    // Restore can't report progress; backup can.
    final int? percent = status == BackupStatus.backingUp
        ? (total == 0 ? 100 : (done * 100 / total).round())
        : null;
    final (String title, String subtitle, AppGlyph icon, Tone tone) = busy
        ? (
            status == BackupStatus.backingUp ? 'Backing up…' : 'Restoring…',
            status == BackupStatus.backingUp
                ? '$done of $total transactions'
                : 'Replacing your data',
            AppGlyphs.cloud,
            (fg: c.brand, bg: c.brandSubtle),
          )
        : last == null
        ? (
            'No backup yet',
            '${_count(info.transactionCount)} not backed up',
            AppGlyphs.cloud,
            c.neutral,
          )
        : (
            'Last backup',
            '${formatDate(last)} · ${formatTime(last)} · '
                '${_count(info.transactionCount)}',
            AppGlyphs.check,
            (fg: c.success, bg: c.successSubtle),
          );
    return AppCard(
      padding: const EdgeInsets.all(AppSpace.s2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              IconTile(icon: icon, tone: tone, size: 48),
              const SizedBox(width: AppSpace.s2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(title, style: context.text.h4),
                    Text(
                      subtitle,
                      style: context.text.bodySm.copyWith(
                        color: c.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (percent != null) Text('$percent%', style: context.text.h4),
            ],
          ),
          if (busy) ...<Widget>[
            const SizedBox(height: AppSpace.s2),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.full),
              child: LinearProgressIndicator(
                value: percent == null ? null : percent / 100,
                minHeight: 8,
                color: c.brand,
                backgroundColor: c.bgSubtle,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
