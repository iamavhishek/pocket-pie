import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/category/category_repo.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/tables.dart';

part 'category_mutation_bloc.freezed.dart';
part 'category_mutation_event.dart';
part 'category_mutation_state.dart';

/// Add, edit, delete and reorder categories (mutation). On success,
/// refetch CategoryListBloc from a BlocListener.
class CategoryMutationBloc
    extends Bloc<CategoryMutationEvent, CategoryMutationState> {
  CategoryMutationBloc({required this._repo})
    : super(const CategoryMutationState()) {
    on<CategoryMutationAdded>(
      (CategoryMutationAdded e, Emitter<CategoryMutationState> emit) => _run(
        emit,
        CategoryMutationAction.added,
        () =>
            _repo.add(name: e.name, kind: e.kind, icon: e.icon, color: e.color),
      ),
    );
    on<CategoryMutationEdited>(
      (CategoryMutationEdited e, Emitter<CategoryMutationState> emit) =>
          _run(emit, CategoryMutationAction.edited, () async {
            await _repo.edit(e.id, name: e.name, icon: e.icon, color: e.color);
            return e.id;
          }),
    );
    on<CategoryMutationDeleted>(
      (CategoryMutationDeleted e, Emitter<CategoryMutationState> emit) =>
          _run(emit, CategoryMutationAction.deleted, () async {
            await _repo.remove(e.id);
            return e.id;
          }),
    );
    on<CategoryMutationReordered>(
      (CategoryMutationReordered e, Emitter<CategoryMutationState> emit) =>
          _run(emit, CategoryMutationAction.reordered, () async {
            await _repo.reorder(e.orderedIds);
            return null;
          }),
    );
    on<CategoryMutationResultCleared>(
      (CategoryMutationResultCleared e, Emitter<CategoryMutationState> emit) =>
          emit(const CategoryMutationState()),
    );
  }

  final CategoryRepo _repo;

  Future<void> _run(
    Emitter<CategoryMutationState> emit,
    CategoryMutationAction action,
    Future<int?> Function() write,
  ) async {
    emit(const CategoryMutationState(status: CategoryMutationStatus.saving));
    try {
      final int? id = await write();
      emit(
        CategoryMutationState(
          status: CategoryMutationStatus.success,
          action: action,
          categoryId: id,
        ),
      );
    } on DbException catch (e) {
      emit(
        CategoryMutationState(status: CategoryMutationStatus.failure, error: e),
      );
    } catch (e, stack) {
      addError(e, stack);
      emit(const CategoryMutationState(status: CategoryMutationStatus.failure));
    }
  }
}
