part of 'category_mutation_bloc.dart';

enum CategoryMutationStatus { idle, saving, success, failure }

enum CategoryMutationAction { added, edited, deleted, reordered }

@freezed
abstract class CategoryMutationState with _$CategoryMutationState {
  const factory CategoryMutationState({
    @Default(CategoryMutationStatus.idle) CategoryMutationStatus status,
    CategoryMutationAction? action,

    /// Id of the added / edited / deleted category; null for a reorder.
    int? categoryId,

    /// `DuplicateNameException`, `InvalidNameException`,
    /// `NotFoundException`; null for an unexpected error.
    DbException? error,
  }) = _CategoryMutationState;
}
