import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/source/source_repo.dart';
import 'package:expense_manager_final/services/db/db_models.dart';

part 'source_list_bloc.freezed.dart';
part 'source_list_event.dart';
part 'source_list_state.dart';

/// Active sources with balances (query). App-wide: Sources tab and the
/// source pickers use it.
class SourceListBloc extends Bloc<SourceListEvent, SourceListState> {
  SourceListBloc({required this._repo}) : super(const SourceListState()) {
    on<SourceListFetched>(_onFetched);
  }

  final SourceRepo _repo;

  Future<void> _onFetched(
    SourceListFetched event,
    Emitter<SourceListState> emit,
  ) async {
    emit(state.copyWith(status: SourceListStatus.loading, error: null));
    try {
      final List<SourceWithBalance> sources = await _repo.fetchActive();
      emit(state.copyWith(status: SourceListStatus.loaded, sources: sources));
    } catch (e, stack) {
      addError(e, stack);
      emit(state.copyWith(status: SourceListStatus.failure, error: e));
    }
  }
}
