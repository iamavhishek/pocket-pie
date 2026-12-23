import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/categories_dao.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';

void main() {
  late AppDatabase db;
  late int cash;
  late int credit;
  late int food;
  late int salary;
  final DateTime day = DateTime(2026, 12, 23, 13);

  TransactionDraft expense(int amount, {int? source, int? category}) =>
      TransactionDraft(
        type: TransactionType.expense,
        amount: amount,
        sourceId: source ?? cash,
        categoryId: category ?? food,
        occurredAt: day,
      );

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    cash = await db.sourcesDao.add(
      name: 'Cash',
      type: SourceType.cash,
      openingBalance: 32000,
    );
    credit = await db.sourcesDao.add(
      name: 'Credit card',
      type: SourceType.credit,
    );
    food = await db.categoriesDao.add(
      name: 'Food',
      kind: CategoryKind.expense,
      icon: 'food',
    );
    salary = await db.categoriesDao.add(
      name: 'Salary',
      kind: CategoryKind.income,
      icon: 'brief',
    );
  });

  tearDown(() => db.close());

  test('settings row exists with defaults', () async {
    final SettingsEntry s = await db.settingsDao.get();
    expect(s.currencyCode, 'USD');
    expect(s.onboardingComplete, isFalse);
    expect(s.reminderMinutes, 1200);
  });

  test('overdraft blocked on cash, allowed on credit', () async {
    await expectLater(
      db.transactionsDao.add(expense(32001)),
      throwsA(
        isA<InsufficientBalanceException>().having(
          (InsufficientBalanceException e) => e.available,
          'available',
          32000,
        ),
      ),
    );
    expect(
      await db.balanceOf(cash),
      32000,
      reason: 'failed insert rolled back',
    );

    await db.transactionsDao.add(expense(5000, source: credit));
    expect(await db.balanceOf(credit), -5000);
  });

  test('editing an amount up is checked without the old value', () async {
    final int id = await db.transactionsDao.add(expense(30000));
    await db.transactionsDao.edit(id, expense(32000));
    expect(await db.balanceOf(cash), 0);
    await expectLater(
      db.transactionsDao.edit(id, expense(32001)),
      throwsA(isA<InsufficientBalanceException>()),
    );
    expect(await db.balanceOf(cash), 0);
  });

  test('deleting income that was spent is blocked', () async {
    final int income = await db.transactionsDao.add(
      TransactionDraft(
        type: TransactionType.income,
        amount: 10000,
        sourceId: cash,
        categoryId: salary,
        occurredAt: day,
      ),
    );
    await db.transactionsDao.add(expense(42000));
    await expectLater(
      db.transactionsDao.remove(income),
      throwsA(isA<InsufficientBalanceException>()),
    );
    expect(await db.balanceOf(cash), 0);
  });

  test('remove then restore (Undo) puts the row back', () async {
    final int id = await db.transactionsDao.add(expense(1240));
    final TransactionEntry removed = await db.transactionsDao.remove(id);
    expect(await db.balanceOf(cash), 32000);
    await db.transactionsDao.restore(removed);
    expect(await db.balanceOf(cash), 30760);
  });

  test('transfer moves money and is excluded from totals', () async {
    await db.transactionsDao.add(
      TransactionDraft(
        type: TransactionType.transfer,
        amount: 2000,
        sourceId: cash,
        toSourceId: credit,
        occurredAt: day,
      ),
    );
    expect(await db.balanceOf(cash), 30000);
    expect(await db.balanceOf(credit), 2000);
    final PeriodSummary sum = await db.transactionsDao.getSummary(
      DateTime(2026, 12),
      DateTime(2027),
    );
    expect(sum, const PeriodSummary(income: 0, expense: 0));
  });

  test('transfer rules', () async {
    TransactionDraft transfer({int? to, int? category}) => TransactionDraft(
      type: TransactionType.transfer,
      amount: 100,
      sourceId: cash,
      toSourceId: to,
      categoryId: category,
      occurredAt: day,
    );
    await expectLater(
      db.transactionsDao.add(transfer(to: cash)),
      throwsA(isA<SameSourceTransferException>()),
    );
    await expectLater(
      db.transactionsDao.add(transfer(to: credit, category: food)),
      throwsA(isA<InvalidCategoryException>()),
    );
  });

  test('new expense needs a matching category', () async {
    await expectLater(
      db.transactionsDao.add(expense(100).copyWith(categoryId: null)),
      throwsA(isA<InvalidCategoryException>()),
    );
    await expectLater(
      db.transactionsDao.add(expense(100, category: salary)),
      throwsA(isA<InvalidCategoryException>()),
    );
    await expectLater(
      db.transactionsDao.add(expense(0)),
      throwsA(isA<InvalidAmountException>()),
    );
  });

  test('deleting a category makes its transactions Uncategorized', () async {
    final int id = await db.transactionsDao.add(expense(1240));
    await db.categoriesDao.remove(food);
    final TransactionDetail? d = await db.transactionsDao.getById(id);
    expect(d!.transaction.categoryId, isNull);
    expect(d.category, isNull);

    final List<CategoryTotal> totals = await db.transactionsDao
        .getCategoryTotals(
          CategoryKind.expense,
          DateTime(2026, 12),
          DateTime(2027),
        );
    expect(totals.single.category, isNull);
    expect(totals.single.total, 1240);

    // Editing the note keeps it Uncategorized without picking a category.
    await db.transactionsDao.edit(
      id,
      expense(1240).copyWith(categoryId: null, note: 'x'),
    );
  });

  test('category totals carry their category, largest first', () async {
    final int bills = await db.categoriesDao.add(
      name: 'Bills',
      kind: CategoryKind.expense,
      icon: 'bolt',
    );
    await db.transactionsDao.add(expense(500));
    await db.transactionsDao.add(expense(700));
    await db.transactionsDao.add(expense(300, category: bills));

    final List<CategoryTotal> totals = await db.transactionsDao
        .getCategoryTotals(
          CategoryKind.expense,
          DateTime(2026, 12),
          DateTime(2027),
        );
    expect(totals, hasLength(2));
    expect(totals.first.category?.id, food);
    expect(totals.first.total, 1200);
    expect(totals.first.count, 2);
    expect(totals.last.category?.name, 'Bills');
    expect(totals.last.total, 300);
  });

  test('foreign keys are enforced', () async {
    await expectLater(
      db.customStatement(
        "INSERT INTO transactions (type, amount, source_id, occurred_at) "
        "VALUES ('expense', 1, 999, 0)",
      ),
      throwsA(isA<Exception>()),
    );
  });

  test('duplicate names are case-insensitive and trimmed', () async {
    await expectLater(
      db.sourcesDao.add(name: ' cash ', type: SourceType.cash),
      throwsA(isA<DuplicateNameException>()),
    );
    await expectLater(
      db.categoriesDao.add(
        name: 'FOOD',
        kind: CategoryKind.expense,
        icon: 'food',
      ),
      throwsA(isA<DuplicateNameException>()),
    );
    // Same name is fine across kinds.
    await db.categoriesDao.add(
      name: 'Food',
      kind: CategoryKind.income,
      icon: 'food',
    );
    await expectLater(
      db.sourcesDao.add(name: '   ', type: SourceType.cash),
      throwsA(isA<InvalidNameException>()),
    );
  });

  test('archive needs zero balance and another active source', () async {
    await expectLater(
      db.sourcesDao.archive(cash),
      throwsA(isA<SourceHasBalanceException>()),
    );
    await db.sourcesDao.archive(credit);
    expect(
      (await db.sourcesDao.getActive()).map(
        (SourceWithBalance s) => s.source.id,
      ),
      <int>[cash],
    );
    await expectLater(
      db.transactionsDao.add(expense(100, source: credit)),
      throwsA(isA<InactiveSourceException>()),
    );

    final int wallet = await db.sourcesDao.add(
      name: 'Wallet',
      type: SourceType.wallet,
    );
    await db.sourcesDao.archive(wallet);
    await db.transactionsDao.add(expense(32000));
    await expectLater(
      db.sourcesDao.archive(cash),
      throwsA(isA<LastSourceException>()),
    );
  });

  test('switching credit to cash while negative is blocked', () async {
    await db.transactionsDao.add(expense(500, source: credit));
    await expectLater(
      db.sourcesDao.edit(credit, type: SourceType.cash),
      throwsA(isA<InsufficientBalanceException>()),
    );
  });

  test('filters and search', () async {
    await db.transactionsDao.add(expense(1240).copyWith(note: 'Lunch 100%'));
    await db.transactionsDao.add(
      expense(4500, source: credit).copyWith(note: 'Shoes'),
    );

    Future<int> count(TransactionFilter f) async =>
        (await db.transactionsDao.getFiltered(f)).length;
    expect(await count(const TransactionFilter()), 2);
    expect(await count(const TransactionFilter(query: 'lunch')), 1);
    expect(await count(const TransactionFilter(query: '100%')), 1);
    expect(
      await count(const TransactionFilter(query: '%')),
      1,
      reason: '% is escaped',
    );
    expect(
      await count(const TransactionFilter(query: 'credit')),
      1,
      reason: 'source name',
    );
    expect(await count(TransactionFilter(sourceIds: <int>{credit})), 1);
    expect(await count(const TransactionFilter(minAmount: 2000)), 1);
    expect(await count(const TransactionFilter(limit: 1)), 1);
  });

  test('daily totals and CSV export', () async {
    await db.transactionsDao.add(expense(1240).copyWith(note: 'Lunch, "big"'));
    final List<DailyTotal> days = await db.transactionsDao.getDailyTotals(
      DateTime(2026, 12),
      DateTime(2027),
    );
    expect(
      days.single,
      DailyTotal(day: DateTime(2026, 12, 23), income: 0, expense: 1240),
    );

    final String csv = await db.transactionsDao.exportCsv();
    expect(
      csv.split('\n')[1],
      contains('expense,-12.40,Food,Cash,,"Lunch, ""big"""'),
    );
  });

  test('starters and erase all', () async {
    await db.categoriesDao.addStarters(
      CategoriesDao.starters.where((StarterCategory s) => s.selectedByDefault),
    );
    expect((await db.categoriesDao.getByKind(CategoryKind.expense)).length, 8);
    expect((await db.categoriesDao.getByKind(CategoryKind.income)).length, 5);

    await db.settingsDao.completeOnboarding();
    await db.transactionsDao.add(expense(100));
    await db.eraseAll();
    expect(await db.sourcesDao.getActive(), isEmpty);
    expect((await db.settingsDao.get()).onboardingComplete, isFalse);
  });

  test('getActive reports balances and total', () async {
    await db.transactionsDao.add(expense(1240));
    expect(await db.sourcesDao.getTotalBalance(), 30760);
  });
}
