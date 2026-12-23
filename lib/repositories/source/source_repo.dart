import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';

/// Sources (Cash, Bank, Wallet, Credit). Amounts are minor units (cents).
///
/// Writes throw `DbException` subtypes from `db_exceptions.dart`.
abstract interface class SourceRepo {
  /// Active sources with balances, oldest first.
  Future<List<SourceWithBalance>> fetchActive();

  /// One source (archived too) with its balance; null if missing.
  Future<SourceWithBalance?> fetchById(int id);

  Future<int> add({
    required String name,
    required SourceType type,
    int openingBalance,
  });

  /// Fields left null keep their value.
  Future<void> edit(
    int id, {
    String? name,
    SourceType? type,
    int? openingBalance,
  });

  /// Removes the source from use. Its balance must be zero.
  Future<void> archive(int id);
}
