import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';

/// Expenses, income and transfers. Amounts are minor units (cents).
///
/// Writes throw the `DbException` subtypes from `db_exceptions.dart` when a
/// rule is broken (overdraft, missing category, same-source transfer…).
abstract interface class TransactionRepo {
  /// Activity list, newest first.
  Future<List<TransactionDetail>> fetchAll([TransactionFilter filter]);

  /// Null if no transaction has this id.
  Future<TransactionDetail?> fetchById(int id);

  Future<int> add(TransactionDraft draft);

  Future<void> edit(int id, TransactionDraft draft);

  /// Returns the deleted row so it can be put back with [restore] (Undo).
  Future<TransactionEntry> remove(int id);

  Future<void> restore(TransactionEntry entry);

  /// Income and expense in [from, to); transfers excluded.
  Future<PeriodSummary> fetchSummary(DateTime from, DateTime to);

  Future<List<CategoryTotal>> fetchCategoryTotals(
    CategoryKind kind,
    DateTime from,
    DateTime to,
  );

  Future<List<DailyTotal>> fetchDailyTotals(DateTime from, DateTime to);

  Future<String> exportCsv([TransactionFilter filter]);

  /// How many transactions match [filter] (limit ignored).
  Future<int> countMatching(TransactionFilter filter);
}
