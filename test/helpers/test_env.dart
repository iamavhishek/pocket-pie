import 'package:drift/native.dart';

import 'fakes.dart';

import 'package:expense_manager_final/repositories/category/category_repo_impl.dart';
import 'package:expense_manager_final/repositories/settings/settings_repo_impl.dart';
import 'package:expense_manager_final/repositories/source/source_repo_impl.dart';
import 'package:expense_manager_final/repositories/transaction/transaction_repo_impl.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';

/// In-memory database with real repos and a little seed data:
/// Cash $100 (cash), Credit card $0 (credit), Food (expense),
/// Salary (income).
class TestEnv {
  TestEnv._(this.db)
    : transactions = TransactionRepoImpl(db),
      sources = SourceRepoImpl(db),
      categories = CategoryRepoImpl(db),
      settings = SettingsRepoImpl(
        db,
        reminders: FakeReminderService(),
        pinStore: FakePinStore(),
      );

  final AppDatabase db;
  final TransactionRepoImpl transactions;
  final SourceRepoImpl sources;
  final CategoryRepoImpl categories;
  final SettingsRepoImpl settings;

  late int cash;
  late int credit;
  late int food;
  late int salary;

  static final DateTime day = DateTime(2026, 12, 23, 13);

  static Future<TestEnv> create({bool seed = true}) async {
    final TestEnv env = TestEnv._(
      await AppDatabase.makeInstance(NativeDatabase.memory()),
    );
    if (seed) {
      env.cash = await env.sources.add(
        name: 'Cash',
        type: SourceType.cash,
        openingBalance: 10000,
      );
      env.credit = await env.sources.add(
        name: 'Credit card',
        type: SourceType.credit,
      );
      env.food = await env.categories.add(
        name: 'Food',
        kind: CategoryKind.expense,
        icon: 'food',
      );
      env.salary = await env.categories.add(
        name: 'Salary',
        kind: CategoryKind.income,
        icon: 'brief',
      );
    }
    return env;
  }

  TransactionDraft expense(int amount, {int? source, String? note}) =>
      TransactionDraft(
        type: TransactionType.expense,
        amount: amount,
        sourceId: source ?? cash,
        categoryId: food,
        note: note,
        occurredAt: day,
      );

  Future<void> close() => db.close();
}
