import 'package:expense_manager_final/repositories/category/category_repo.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/categories_dao.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';

/// [CategoryRepo] backed by the local drift database.
class CategoryRepoImpl implements CategoryRepo {
  CategoryRepoImpl(AppDatabase db) : _dao = db.categoriesDao;

  final CategoriesDao _dao;

  @override
  List<StarterCategory> get starters => CategoriesDao.starters;

  @override
  Future<List<CategoryEntry>> fetchByKind(CategoryKind kind) =>
      _dao.getByKind(kind);

  @override
  Future<Map<int, int>> fetchUsageCounts() => _dao.getUsageCounts();

  @override
  Future<int> add({
    required String name,
    required CategoryKind kind,
    required String icon,
    int color = 0,
  }) => _dao.add(name: name, kind: kind, icon: icon, color: color);

  @override
  Future<void> edit(int id, {String? name, String? icon, int? color}) =>
      _dao.edit(id, name: name, icon: icon, color: color);

  @override
  Future<void> remove(int id) => _dao.remove(id);

  @override
  Future<void> reorder(List<int> orderedIds) => _dao.reorder(orderedIds);
}
