import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/transaction/transaction_repo.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';

part 'transaction_mutation_bloc.freezed.dart';
part 'transaction_mutation_event.dart';
part 'transaction_mutation_state.dart';

/// Delete and Undo (mutation). On success, refetch the query blocs from a
/// BlocListener.
class TransactionMutationBloc
    extends Bloc<TransactionMutationEvent, TransactionMutationState> {
  TransactionMutationBloc({required this._repo})
    : super(const TransactionMutationState()) {
    on<TransactionMutationDeleted>(_onDeleted);
    on<TransactionMutationDeleteUndone>(_onDeleteUndone);
    on<TransactionMutationResultCleared>(
      (
        TransactionMutationResultCleared e,
        Emitter<TransactionMutationState> emit,
      ) => emit(
        state.copyWith(
          status: TransactionMutationStatus.idle,
          action: null,
          error: null,
        ),
      ),
    );
  }

  final TransactionRepo _repo;

  Future<void> _onDeleted(
    TransactionMutationDeleted event,
    Emitter<TransactionMutationState> emit,
  ) async {
    _saving(emit);
    try {
      final TransactionEntry removed = await _repo.remove(event.id);
      emit(
        state.copyWith(
          status: TransactionMutationStatus.success,
          action: TransactionMutationAction.deleted,
          lastDeleted: removed,
        ),
      );
    } on DbException catch (e) {
      emit(state.copyWith(status: TransactionMutationStatus.failure, error: e));
    } catch (e, stack) {
      addError(e, stack);
      emit(state.copyWith(status: TransactionMutationStatus.failure));
    }
  }

  Future<void> _onDeleteUndone(
    TransactionMutationDeleteUndone event,
    Emitter<TransactionMutationState> emit,
  ) async {
    final TransactionEntry? entry = state.lastDeleted;
    if (entry == null) return;
    _saving(emit);
    try {
      await _repo.restore(entry);
      emit(
        state.copyWith(
          status: TransactionMutationStatus.success,
          action: TransactionMutationAction.restored,
        ),
      );
    } on DbException catch (e) {
      emit(state.copyWith(status: TransactionMutationStatus.failure, error: e));
    } catch (e, stack) {
      addError(e, stack);
      emit(state.copyWith(status: TransactionMutationStatus.failure));
    }
  }

  /// Any new write ends the Undo window.
  void _saving(Emitter<TransactionMutationState> emit) => emit(
    state.copyWith(
      status: TransactionMutationStatus.saving,
      action: null,
      error: null,
      lastDeleted: null,
    ),
  );
}
