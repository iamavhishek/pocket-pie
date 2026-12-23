import 'package:drift/drift.dart';

import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';

part 'categories_dao.g.dart';

/// Expense and income categories.
@DriftAccessor(tables: <Type>[Categories, Transactions])
class CategoriesDao extends DatabaseAccessor<AppDatabase>
    with _$CategoriesDaoMixin {
  CategoriesDao(super.attachedDatabase);

  static const int maxNameLength = 32;

  /// Categories offered in onboarding. Icon keys match the design's icon
  /// ids; colors index the category palette (0 indigo, 1 purple, 2 amber,
  /// 3 teal, 4 pink, 5 gray).
  static const List<StarterCategory> starters = <StarterCategory>[
    StarterCategory(
      name: 'Food',
      kind: CategoryKind.expense,
      icon: 'food',
      color: 0,
      selectedByDefault: true,
    ),
    StarterCategory(
      name: 'Transport',
      kind: CategoryKind.expense,
      icon: 'car',
      color: 4,
      selectedByDefault: true,
    ),
    StarterCategory(
      name: 'Shopping',
      kind: CategoryKind.expense,
      icon: 'bag',
      color: 2,
      selectedByDefault: true,
    ),
    StarterCategory(
      name: 'Bills',
      kind: CategoryKind.expense,
      icon: 'bolt',
      color: 3,
      selectedByDefault: true,
    ),
    StarterCategory(
      name: 'Health',
      kind: CategoryKind.expense,
      icon: 'heart',
      color: 1,
      selectedByDefault: true,
    ),
    StarterCategory(
      name: 'Leisure',
      kind: CategoryKind.expense,
      icon: 'film',
      color: 1,
      selectedByDefault: true,
    ),
    StarterCategory(
      name: 'Groceries',
      kind: CategoryKind.expense,
      icon: 'cart',
      color: 3,
      selectedByDefault: true,
    ),
    StarterCategory(
      name: 'Gifts',
      kind: CategoryKind.expense,
      icon: 'gift',
      color: 2,
      selectedByDefault: true,
    ),
    StarterCategory(
      name: 'Education',
      kind: CategoryKind.expense,
      icon: 'note',
      color: 0,
      selectedByDefault: false,
    ),
    StarterCategory(
      name: 'Pets',
      kind: CategoryKind.expense,
      icon: 'heart',
      color: 4,
      selectedByDefault: false,
    ),
    StarterCategory(
      name: 'Salary',
      kind: CategoryKind.income,
      icon: 'brief',
      color: 3,
      selectedByDefault: true,
    ),
    StarterCategory(
      name: 'Freelance',
      kind: CategoryKind.income,
      icon: 'edit',
      color: 0,
      selectedByDefault: true,
    ),
    StarterCategory(
      name: 'Investments',
      kind: CategoryKind.income,
      icon: 'trend',
      color: 1,
      selectedByDefault: true,
    ),
    StarterCategory(
      name: 'Gifts',
      kind: CategoryKind.income,
      icon: 'gift',
      color: 2,
      selectedByDefault: true,
    ),
    StarterCategory(
      name: 'Refunds',
      kind: CategoryKind.income,
      icon: 'coin',
      color: 4,
      selectedByDefault: true,
    ),
    StarterCategory(
      name: 'Rental',
      kind: CategoryKind.income,
      icon: 'home',
      color: 3,
      selectedByDefault: false,
    ),
  ];

  /// Categories of [kind] in display order.
  Future<List<CategoryEntry>> getByKind(CategoryKind kind) =>
      _byKind(kind).get();

  /// Number of transactions per category id (for "12 transactions" copy).
  Future<Map<int, int>> getUsageCounts() async {
    final Expression<int> count = transactions.id.count();
    final JoinedSelectStatement<HasResultSet, dynamic> q =
        selectOnly(transactions)
          ..addColumns(<Expression<Object>>[transactions.categoryId, count])
          ..where(transactions.categoryId.isNotNull())
          ..groupBy(<Expression<Object>>[transactions.categoryId]);
    final List<TypedResult> rows = await q.get();
    return <int, int>{
      for (final TypedResult r in rows)
        r.read(transactions.categoryId)!: r.read(count) ?? 0,
    };
  }

  SimpleSelectStatement<$CategoriesTable, CategoryEntry> _byKind(
    CategoryKind kind,
  ) => select(categories)
    ..where(($CategoriesTable c) => c.kind.equalsValue(kind))
    ..orderBy(<OrderClauseGenerator<$CategoriesTable>>[
      ($CategoriesTable c) => OrderingTerm.asc(c.sortOrder),
      ($CategoriesTable c) => OrderingTerm.asc(c.id),
    ]);

  /// Adds a category at the end of its list.
  ///
  /// Throws [InvalidNameException] or [DuplicateNameException].
  Future<int> add({
    required String name,
    required CategoryKind kind,
    required String icon,
    int color = 0,
  }) => transaction(() async {
    final String clean = await _checkName(name, kind);
    final Expression<int> maxOrder = categories.sortOrder.max();
    final int? last =
        await (selectOnly(categories)
              ..addColumns(<Expression<Object>>[maxOrder])
              ..where(categories.kind.equalsValue(kind)))
            .map((TypedResult r) => r.read(maxOrder))
            .getSingle();
    return into(categories).insert(
      CategoriesCompanion.insert(
        name: clean,
        kind: kind,
        icon: icon,
        color: Value<int>(color),
        sortOrder: Value<int>((last ?? -1) + 1),
      ),
    );
  });

  /// Inserts the chosen [starters] (onboarding), skipping names that
  /// already exist for that kind.
  Future<void> addStarters(Iterable<StarterCategory> chosen) =>
      transaction(() async {
        int order = 0;
        for (final StarterCategory s in chosen) {
          await into(categories).insert(
            CategoriesCompanion.insert(
              name: s.name,
              kind: s.kind,
              icon: s.icon,
              color: Value<int>(s.color),
              sortOrder: Value<int>(order++),
            ),
            mode: InsertMode.insertOrIgnore,
          );
        }
      });

  /// Edits a category. Fields left null keep their value. The kind can't
  /// change, so existing transactions stay valid.
  ///
  /// Throws [NotFoundException], [InvalidNameException] or
  /// [DuplicateNameException].
  Future<void> edit(int id, {String? name, String? icon, int? color}) =>
      transaction(() async {
        final CategoryEntry current = await _get(id);
        final String? clean = name == null
            ? null
            : await _checkName(name, current.kind, exceptId: id);
        await (update(
          categories,
        )..where(($CategoriesTable c) => c.id.equals(id))).write(
          CategoriesCompanion(
            name: Value<String>.absentIfNull(clean),
            icon: Value<String>.absentIfNull(icon),
            color: Value<int>.absentIfNull(color),
          ),
        );
      });

  /// Saves a new display order for one kind: [orderedIds] top to bottom.
  Future<void> reorder(List<int> orderedIds) => transaction(() async {
    for (int i = 0; i < orderedIds.length; i++) {
      await (update(categories)
            ..where(($CategoriesTable c) => c.id.equals(orderedIds[i])))
          .write(CategoriesCompanion(sortOrder: Value<int>(i)));
    }
  });

  /// Deletes a category. Its transactions become Uncategorized.
  Future<void> remove(int id) => transaction(() async {
    await _get(id);
    await (update(transactions)
          ..where(($TransactionsTable t) => t.categoryId.equals(id)))
        .write(const TransactionsCompanion(categoryId: Value<int?>(null)));
    await (delete(
      categories,
    )..where(($CategoriesTable c) => c.id.equals(id))).go();
  });

  Future<CategoryEntry> _get(int id) async {
    final CategoryEntry? row = await (select(
      categories,
    )..where(($CategoriesTable c) => c.id.equals(id))).getSingleOrNull();
    if (row == null) throw NotFoundException('Category', id);
    return row;
  }

  /// Trims [name] and checks it is valid and unused within [kind]
  /// (case-insensitive).
  Future<String> _checkName(
    String name,
    CategoryKind kind, {
    int? exceptId,
  }) async {
    final String clean = name.trim();
    if (clean.isEmpty || clean.length > maxNameLength) {
      throw InvalidNameException(name);
    }
    final CategoryEntry? clash =
        await (select(categories)
              ..where(
                ($CategoriesTable c) =>
                    c.name.equals(clean) &
                    c.kind.equalsValue(kind) &
                    (exceptId == null
                        ? const Constant<bool>(true)
                        : c.id.equals(exceptId).not()),
              )
              ..limit(1))
            .getSingleOrNull();
    if (clash != null) throw DuplicateNameException(clean);
    return clean;
  }
}
