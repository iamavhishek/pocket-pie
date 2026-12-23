import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/transaction/transaction_repo.dart';
import 'package:expense_manager_final/services/db/db_models.dart';

part 'transaction_list_bloc.freezed.dart';
part 'transaction_list_event.dart';
part 'transaction_list_state.dart';

/// Activity list (query). Fetches with a filter; refetch after writes.
class TransactionListBloc
    extends Bloc<TransactionListEvent, TransactionListState> {
  TransactionListBloc({required this._repo})
    : super(const TransactionListState()) {
    on<TransactionListFetched>(
      (TransactionListFetched e, Emitter<TransactionListState> emit) =>
          _fetch(emit, state.filter),
    );
    on<TransactionListFilterChanged>(
      (TransactionListFilterChanged e, Emitter<TransactionListState> emit) =>
          _fetch(emit, e.filter),
    );
  }

  final TransactionRepo _repo;

  /// Loads the list for [filter]; old rows stay visible while loading. A
  /// result for an outdated filter is dropped.
  Future<void> _fetch(
    Emitter<TransactionListState> emit,
    TransactionFilter filter,
  ) async {
    emit(
      state.copyWith(
        filter: filter,
        status: TransactionListStatus.loading,
        error: null,
      ),
    );
    try {
      final List<TransactionDetail> list = await _repo.fetchAll(filter);
      if (state.filter != filter) return;
      emit(
        state.copyWith(
          status: TransactionListStatus.loaded,
          transactions: list,
        ),
      );
    } catch (e, stack) {
      if (state.filter != filter) return;
      addError(e, stack);
      emit(state.copyWith(status: TransactionListStatus.failure, error: e));
    }
  }
}
