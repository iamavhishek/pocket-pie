import 'package:expense_manager_final/repositories/source/source_repo.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/sources_dao.dart';
import 'package:expense_manager_final/services/db/tables.dart';

/// [SourceRepo] backed by the local drift database.
class SourceRepoImpl implements SourceRepo {
  SourceRepoImpl(AppDatabase db) : _dao = db.sourcesDao;

  final SourcesDao _dao;

  @override
  Future<List<SourceWithBalance>> fetchActive() => _dao.getActive();

  @override
  Future<SourceWithBalance?> fetchById(int id) => _dao.getById(id);

  @override
  Future<int> add({
    required String name,
    required SourceType type,
    int openingBalance = 0,
  }) => _dao.add(name: name, type: type, openingBalance: openingBalance);

  @override
  Future<void> edit(
    int id, {
    String? name,
    SourceType? type,
    int? openingBalance,
  }) => _dao.edit(id, name: name, type: type, openingBalance: openingBalance);

  @override
  Future<void> archive(int id) => _dao.archive(id);
}
