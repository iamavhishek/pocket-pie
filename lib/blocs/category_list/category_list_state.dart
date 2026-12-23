part of 'category_list_bloc.dart';

enum CategoryListStatus { initial, loading, loaded, failure }

@freezed
abstract class CategoryListState with _$CategoryListState {
  const CategoryListState._();

  const factory CategoryListState({
    @Default(CategoryListStatus.initial) CategoryListStatus status,
    @Default(CategoryKind.expense) CategoryKind kind,
    @Default(<CategoryEntry>[]) List<CategoryEntry> expense,
    @Default(<CategoryEntry>[]) List<CategoryEntry> income,

    /// Transactions per category id (delete dialog copy).
    @Default(<int, int>{}) Map<int, int> usageCounts,
    Object? error,
  }) = _CategoryListState;

  /// Categories of the selected tab.
  List<CategoryEntry> get visible => ofKind(kind);

  List<CategoryEntry> ofKind(CategoryKind k) =>
      k == CategoryKind.expense ? expense : income;

  int usageOf(int categoryId) => usageCounts[categoryId] ?? 0;
}
