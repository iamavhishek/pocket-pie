import 'package:expense_manager_final/services/db/db_models.dart';

/// CSV export of transactions.
abstract interface class ExportRepo {
  /// How many transactions [filter] would export.
  Future<int> count(TransactionFilter filter);

  /// Writes the CSV to a file and opens the share sheet. False if the user
  /// dismissed the sheet.
  Future<bool> exportAndShare(TransactionFilter filter);
}
