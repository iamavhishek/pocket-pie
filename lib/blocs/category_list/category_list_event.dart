part of 'category_list_bloc.dart';

@freezed
sealed class CategoryListEvent with _$CategoryListEvent {
  const factory CategoryListEvent.fetched() = CategoryListFetched;

  /// Switches the Expense / Income tab (no fetch).
  const factory CategoryListEvent.kindChanged(CategoryKind kind) =
      CategoryListKindChanged;
}
