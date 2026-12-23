import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/helper/refresh.dart';
import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/blocs/source_list/source_list_bloc.dart';
import 'package:expense_manager_final/blocs/source_mutation/source_mutation_bloc.dart';
import 'package:expense_manager_final/repositories/source/source_repo.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/utils/error_messages.dart';
import 'package:expense_manager_final/utils/money.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';

/// Removes [s] after checks. A non-zero balance shows the blocked dialog
/// (with Transfer); the last source can't be removed. Returns true when
/// removed.
Future<bool> removeSource(BuildContext context, SourceWithBalance s) async {
  final String symbol = context.read<SettingsBloc>().state.currencySymbol;
  final String name = s.source.name;
  if (s.balance != 0) {
    final bool? transfer = await showAppDialog<bool>(
      context,
      builder: (BuildContext context) => AppDialog(
        title: '$name still has ${formatMoney(s.balance, symbol)}',
        message:
            'Move the balance to another source before removing $name. '
            'Its past transactions stay in Activity.',
        actions: <Widget>[
          AppButton(
            label: 'Cancel',
            variant: AppButtonVariant.tonal,
            onPressed: () => Navigator.of(context).pop(false),
          ),
          AppButton(
            label: 'Transfer',
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
    if (transfer == true && context.mounted) {
      await openAddTransaction(
        context,
        type: 'transfer',
        sourceId: s.source.id,
      );
    }
    return false;
  }
  if (context.read<SourceListBloc>().state.sources.length <= 1) {
    await showAppDialog<void>(
      context,
      builder: (BuildContext context) => AppDialog(
        title: "Can't remove $name",
        message: 'You need at least one source. Add another first.',
        actions: <Widget>[
          AppButton(label: 'OK', onPressed: () => Navigator.of(context).pop()),
        ],
      ),
    );
    return false;
  }
  final bool confirmed = await showConfirmDialog(
    context,
    title: 'Remove $name?',
    message: 'Its past transactions stay in Activity.',
    confirmLabel: 'Remove',
    destructive: true,
  );
  if (!confirmed || !context.mounted) return false;
  final SourceMutationBloc bloc = SourceMutationBloc(
    repo: context.read<SourceRepo>(),
  )..add(SourceMutationEvent.archived(s.source.id));
  final SourceMutationState result = await bloc.stream.firstWhere(
    (SourceMutationState r) => r.status != SourceMutationStatus.saving,
  );
  await bloc.close();
  if (!context.mounted) return false;
  final bool ok = result.status == SourceMutationStatus.success;
  if (ok) refreshAfterWrite(context);
  showAppSnackBar(
    context,
    ok ? '$name removed' : errorMessage(result.error, symbol: symbol),
    error: !ok,
  );
  return ok;
}
