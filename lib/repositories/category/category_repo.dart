import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';

/// Expense and income categories.
///
/// Writes throw `DbException` subtypes from `db_exceptions.dart`.
abstract interface class CategoryRepo {
  /// Categories offered in onboarding.
  List<StarterCategory> get starters;

  /// Categories of [kind] in display order.
  Future<List<CategoryEntry>> fetchByKind(CategoryKind kind);

  /// Number of transactions per category id.
  Future<Map<int, int>> fetchUsageCounts();

  Future<int> add({
    required String name,
    required CategoryKind kind,
    required String icon,
    int color,
  });

  /// Fields left null keep their value. The kind can't change.
  Future<void> edit(int id, {String? name, String? icon, int? color});

  /// Deletes the category; its transactions become Uncategorized.
  Future<void> remove(int id);

  /// New order for one kind, top to bottom.
  Future<void> reorder(List<int> orderedIds);
}
