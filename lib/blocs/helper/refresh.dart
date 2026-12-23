import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/app_lock/app_lock_bloc.dart';
import 'package:expense_manager_final/blocs/category_list/category_list_bloc.dart';
import 'package:expense_manager_final/blocs/home/home_bloc.dart';
import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/blocs/source_list/source_list_bloc.dart';
import 'package:expense_manager_final/blocs/transaction_list/transaction_list_bloc.dart';
import 'package:expense_manager_final/blocs/transaction_mutation/transaction_mutation_bloc.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/router/router_path.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';

/// Refetches the app-wide query blocs that show transaction data after a
/// write. Screen-local blocs (source detail…) refetch themselves.
void refreshAfterWrite(BuildContext context) => refresher(context)();

/// Reads the blocs now and returns a callback that refetches them. Use it
/// when the refresh runs later, after [context] may be gone (snackbar
/// Undo on a deleted row).
VoidCallback refresher(BuildContext context) {
  final HomeBloc home = context.read<HomeBloc>();
  final TransactionListBloc list = context.read<TransactionListBloc>();
  final SourceListBloc sources = context.read<SourceListBloc>();
  final CategoryListBloc categories = context.read<CategoryListBloc>();
  return () {
    home.add(const HomeEvent.fetched());
    list.add(const TransactionListEvent.fetched());
    sources.add(const SourceListEvent.fetched());
    categories.add(const CategoryListEvent.fetched());
  };
}

/// After all data was replaced (erase, restore): drops filters and the
/// Home month that may point at old rows, then refetches every app-wide
/// bloc, settings and the lock.
void refreshAfterDataReplaced(BuildContext context) {
  context.read<TransactionListBloc>().add(
    const TransactionListEvent.filterChanged(TransactionFilter()),
  );
  context.read<HomeBloc>().add(HomeEvent.monthChanged(DateTime.now()));
  context.read<SettingsBloc>().add(const SettingsEvent.fetched());
  context.read<AppLockBloc>().add(const AppLockEvent.configRefreshed());
  refreshAfterWrite(context);
}

/// What the transaction detail screen reports when it closes.
enum TransactionOutcome { changed, deleteRequested }

/// Opens Add (optionally a type and source). Returns true when saved;
/// app-wide data is already refreshed then.
Future<bool> openAddTransaction(
  BuildContext context, {
  String? type,
  int? sourceId,
  int? copyOf,
}) async {
  final bool? saved = await context.push<bool>(
    RoutePath.addFor(type: type, sourceId: sourceId, copyOf: copyOf),
  );
  if (saved == true && context.mounted) {
    refreshAfterWrite(context);
    showAppSnackBar(context, 'Saved');
  }
  return saved == true;
}

/// Opens transaction [id]. Handles edits and delete (with Undo). Returns
/// true when something changed, so local screens can refetch.
Future<bool> openTransaction(BuildContext context, int id) async {
  final TransactionOutcome? outcome = await context.push<TransactionOutcome>(
    RoutePath.transactionFor(id),
  );
  if (!context.mounted || outcome == null) return false;
  if (outcome == TransactionOutcome.deleteRequested) {
    return deleteTransactionWithUndo(context, id);
  }
  refreshAfterWrite(context);
  return true;
}

/// Deletes transaction [id], refreshes, and shows a snackbar with Undo.
/// Returns true when the delete succeeded.
Future<bool> deleteTransactionWithUndo(BuildContext context, int id) async {
  final VoidCallback refresh = refresher(context);
  final TransactionMutationBloc bloc = context.read<TransactionMutationBloc>()
    ..add(TransactionMutationEvent.deleted(id));
  final TransactionMutationState result = await bloc.stream.firstWhere(
    (TransactionMutationState s) =>
        s.status != TransactionMutationStatus.saving,
  );
  if (!context.mounted) return false;
  final bool ok = result.status == TransactionMutationStatus.success;
  if (ok) refresh();
  showAppSnackBar(
    context,
    ok ? 'Transaction deleted' : 'Could not delete. Try again.',
    error: !ok,
    actionLabel: ok ? 'Undo' : null,
    onAction: ok
        ? () async {
            bloc.add(const TransactionMutationEvent.deleteUndone());
            await bloc.stream.firstWhere(
              (TransactionMutationState s) =>
                  s.status != TransactionMutationStatus.saving,
            );
            refresh();
          }
        : null,
  );
  return ok;
}
