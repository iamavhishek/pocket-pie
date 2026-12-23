import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/transaction/transaction_repo.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/db_models.dart';

part 'transaction_detail_bloc.freezed.dart';
part 'transaction_detail_event.dart';
part 'transaction_detail_state.dart';

/// One transaction with its source, destination and category (query).
class TransactionDetailBloc
    extends Bloc<TransactionDetailEvent, TransactionDetailState> {
  TransactionDetailBloc({required this._repo})
    : super(const TransactionDetailState()) {
    on<TransactionDetailFetched>(_onFetched);
  }

  final TransactionRepo _repo;

  Future<void> _onFetched(
    TransactionDetailFetched event,
    Emitter<TransactionDetailState> emit,
  ) async {
    emit(state.copyWith(status: TransactionDetailStatus.loading, error: null));
    try {
      final TransactionDetail? detail = await _repo.fetchById(event.id);
      if (detail == null) {
        emit(
          state.copyWith(
            status: TransactionDetailStatus.failure,
            detail: null,
            error: NotFoundException('Transaction', event.id),
          ),
        );
        return;
      }
      emit(
        state.copyWith(status: TransactionDetailStatus.loaded, detail: detail),
      );
    } catch (e, stack) {
      addError(e, stack);
      emit(state.copyWith(status: TransactionDetailStatus.failure, error: e));
    }
  }
}
