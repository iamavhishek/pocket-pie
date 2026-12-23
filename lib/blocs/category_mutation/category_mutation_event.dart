part of 'category_mutation_bloc.dart';

@freezed
sealed class CategoryMutationEvent with _$CategoryMutationEvent {
  /// [icon] is a design icon key; [color] indexes the category palette.
  const factory CategoryMutationEvent.added({
    required String name,
    required CategoryKind kind,
    required String icon,
    @Default(0) int color,
  }) = CategoryMutationAdded;

  /// Fields left null keep their value. The kind can't change.
  const factory CategoryMutationEvent.edited(
    int id, {
    String? name,
    String? icon,
    int? color,
  }) = CategoryMutationEdited;

  /// Deletes the category; its transactions become Uncategorized.
  const factory CategoryMutationEvent.deleted(int id) = CategoryMutationDeleted;

  /// New order for one kind, top to bottom.
  const factory CategoryMutationEvent.reordered(List<int> orderedIds) =
      CategoryMutationReordered;

  const factory CategoryMutationEvent.resultCleared() =
      CategoryMutationResultCleared;
}
