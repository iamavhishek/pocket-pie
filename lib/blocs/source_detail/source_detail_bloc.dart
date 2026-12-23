import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/source/source_repo.dart';
import 'package:expense_manager_final/repositories/transaction/transaction_repo.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/db_models.dart';

part 'source_detail_bloc.freezed.dart';
part 'source_detail_event.dart';
part 'source_detail_state.dart';

/// One source with its balance and transactions (query).
class SourceDetailBloc extends Bloc<SourceDetailEvent, SourceDetailState> {
  SourceDetailBloc({required this._sourceRepo, required this._transactionRepo})
    : super(const SourceDetailState()) {
    on<SourceDetailFetched>(_onFetched);
  }

  final SourceRepo _sourceRepo;
  final TransactionRepo _transactionRepo;

  Future<void> _onFetched(
    SourceDetailFetched event,
    Emitter<SourceDetailState> emit,
  ) async {
    emit(state.copyWith(status: SourceDetailStatus.loading, error: null));
    try {
      final (
        SourceWithBalance? source,
        List<TransactionDetail> transactions,
      ) = await (
        _sourceRepo.fetchById(event.id),
        _transactionRepo.fetchAll(
          TransactionFilter(sourceIds: <int>{event.id}),
        ),
      ).wait;
      if (source == null) {
        emit(
          state.copyWith(
            status: SourceDetailStatus.failure,
            source: null,
            transactions: <TransactionDetail>[],
            error: NotFoundException('Source', event.id),
          ),
        );
        return;
      }
      emit(
        state.copyWith(
          status: SourceDetailStatus.loaded,
          source: source,
          transactions: transactions,
        ),
      );
    } catch (e, stack) {
      addError(e, stack);
      emit(state.copyWith(status: SourceDetailStatus.failure, error: e));
    }
  }
}
