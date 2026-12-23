import 'package:expense_manager_final/repositories/transaction/transaction_repo.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/services/db/transactions_dao.dart';

/// [TransactionRepo] backed by the local drift database.
class TransactionRepoImpl implements TransactionRepo {
  TransactionRepoImpl(AppDatabase db) : _dao = db.transactionsDao;

  final TransactionsDao _dao;

  @override
  Future<List<TransactionDetail>> fetchAll([
    TransactionFilter filter = const TransactionFilter(),
  ]) => _dao.getFiltered(filter);

  @override
  Future<TransactionDetail?> fetchById(int id) => _dao.getById(id);

  @override
  Future<int> add(TransactionDraft draft) => _dao.add(draft);

  @override
  Future<void> edit(int id, TransactionDraft draft) => _dao.edit(id, draft);

  @override
  Future<TransactionEntry> remove(int id) => _dao.remove(id);

  @override
  Future<void> restore(TransactionEntry entry) => _dao.restore(entry);

  @override
  Future<PeriodSummary> fetchSummary(DateTime from, DateTime to) =>
      _dao.getSummary(from, to);

  @override
  Future<List<CategoryTotal>> fetchCategoryTotals(
    CategoryKind kind,
    DateTime from,
    DateTime to,
  ) => _dao.getCategoryTotals(kind, from, to);

  @override
  Future<List<DailyTotal>> fetchDailyTotals(DateTime from, DateTime to) =>
      _dao.getDailyTotals(from, to);

  @override
  Future<String> exportCsv([
    TransactionFilter filter = const TransactionFilter(),
  ]) => _dao.exportCsv(filter);

  @override
  Future<int> countMatching(TransactionFilter filter) async =>
      (await _dao.getFiltered(filter.copyWith(limit: null, offset: 0))).length;
}
