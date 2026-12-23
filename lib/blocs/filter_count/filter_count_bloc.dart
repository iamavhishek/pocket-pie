import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/transaction/transaction_repo.dart';
import 'package:expense_manager_final/services/db/db_models.dart';

part 'filter_count_bloc.freezed.dart';
part 'filter_count_event.dart';

/// Live count on the Filters button ("Show 12 transactions"). The state is
/// null until the first count is ready or when counting failed.
class FilterCountBloc extends Bloc<FilterCountEvent, int?> {
  FilterCountBloc({required this._repo}) : super(null) {
    on<FilterCountRequested>((
      FilterCountRequested e,
      Emitter<int?> emit,
    ) async {
      _latest = e.filter;
      try {
        final int count = await _repo.countMatching(e.filter);
        // A newer filter was asked for meanwhile.
        if (_latest == e.filter) emit(count);
      } catch (error, stack) {
        addError(error, stack);
        if (_latest == e.filter) emit(null);
      }
    });
  }

  final TransactionRepo _repo;
  TransactionFilter? _latest;
}
