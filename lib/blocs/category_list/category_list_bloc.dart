import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/category/category_repo.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/tables.dart';

part 'category_list_bloc.freezed.dart';
part 'category_list_event.dart';
part 'category_list_state.dart';

/// Expense and income categories plus usage counts (query). App-wide:
/// Categories screen and the category pickers use it. Both kinds load
/// together so switching tabs needs no fetch.
class CategoryListBloc extends Bloc<CategoryListEvent, CategoryListState> {
  CategoryListBloc({required this._repo}) : super(const CategoryListState()) {
    on<CategoryListFetched>(_onFetched);
    on<CategoryListKindChanged>(
      (CategoryListKindChanged e, Emitter<CategoryListState> emit) =>
          emit(state.copyWith(kind: e.kind)),
    );
  }

  final CategoryRepo _repo;

  Future<void> _onFetched(
    CategoryListFetched event,
    Emitter<CategoryListState> emit,
  ) async {
    emit(state.copyWith(status: CategoryListStatus.loading, error: null));
    try {
      final (
        List<CategoryEntry> expense,
        List<CategoryEntry> income,
        Map<int, int> usage,
      ) = await (
        _repo.fetchByKind(CategoryKind.expense),
        _repo.fetchByKind(CategoryKind.income),
        _repo.fetchUsageCounts(),
      ).wait;
      emit(
        state.copyWith(
          status: CategoryListStatus.loaded,
          expense: expense,
          income: income,
          usageCounts: usage,
        ),
      );
    } catch (e, stack) {
      addError(e, stack);
      emit(state.copyWith(status: CategoryListStatus.failure, error: e));
    }
  }
}
