import 'package:flutter_test/flutter_test.dart';

import 'package:expense_manager_final/blocs/category_mutation/category_mutation_bloc.dart';
import 'package:expense_manager_final/blocs/settings_mutation/settings_mutation_bloc.dart';
import 'package:expense_manager_final/blocs/source_mutation/source_mutation_bloc.dart';
import 'package:expense_manager_final/blocs/transaction_mutation/transaction_mutation_bloc.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/tables.dart';

import '../helpers/test_env.dart';

void main() {
  late TestEnv env;

  setUp(() async => env = await TestEnv.create());
  tearDown(() => env.close());

  /// Success or failure, for any mutation status enum.
  bool done(Enum s) => s.name == 'success' || s.name == 'failure';

  test('TransactionMutationBloc: delete, undo, blocked delete', () async {
    final TransactionMutationBloc bloc = TransactionMutationBloc(
      repo: env.transactions,
    );
    addTearDown(bloc.close);
    final int id = await env.transactions.add(env.expense(500));

    bloc.add(TransactionMutationEvent.deleted(id));
    TransactionMutationState s = await bloc.stream.firstWhere(
      (TransactionMutationState s) => done(s.status),
    );
    expect(s.action, TransactionMutationAction.deleted);
    expect(s.canUndo, isTrue);
    expect(await env.db.balanceOf(env.cash), 10000);

    bloc.add(const TransactionMutationEvent.deleteUndone());
    s = await bloc.stream.firstWhere(
      (TransactionMutationState s) =>
          s.action == TransactionMutationAction.restored,
    );
    expect(s.canUndo, isFalse);
    expect(await env.db.balanceOf(env.cash), 9500);

    // Income already spent can't be deleted.
    final int income = await env.transactions.add(
      env
          .expense(1000)
          .copyWith(type: TransactionType.income, categoryId: env.salary),
    );
    await env.transactions.add(env.expense(10000));
    bloc.add(TransactionMutationEvent.deleted(income));
    s = await bloc.stream.firstWhere(
      (TransactionMutationState s) =>
          s.status == TransactionMutationStatus.failure,
    );
    expect(s.error, isA<InsufficientBalanceException>());

    bloc.add(const TransactionMutationEvent.resultCleared());
    s = await bloc.stream.firstWhere(
      (TransactionMutationState s) =>
          s.status == TransactionMutationStatus.idle,
    );
    expect(s.error, isNull);
  });

  test('SourceMutationBloc: add, duplicate, archive blocked', () async {
    final SourceMutationBloc bloc = SourceMutationBloc(repo: env.sources);
    addTearDown(bloc.close);

    bloc.add(
      const SourceMutationEvent.added(name: 'Wallet', type: SourceType.wallet),
    );
    SourceMutationState s = await bloc.stream.firstWhere(
      (SourceMutationState s) => done(s.status),
    );
    expect(s.action, SourceMutationAction.added);
    final int wallet = s.sourceId!;

    bloc.add(
      const SourceMutationEvent.added(name: 'cash', type: SourceType.cash),
    );
    s = await bloc.stream.firstWhere((SourceMutationState s) => done(s.status));
    expect(s.error, isA<DuplicateNameException>());

    bloc.add(SourceMutationEvent.archived(env.cash));
    s = await bloc.stream.firstWhere((SourceMutationState s) => done(s.status));
    expect(s.error, isA<SourceHasBalanceException>());

    bloc.add(SourceMutationEvent.edited(wallet, name: 'Phone wallet'));
    s = await bloc.stream.firstWhere((SourceMutationState s) => done(s.status));
    expect(s.action, SourceMutationAction.edited);

    bloc.add(SourceMutationEvent.archived(wallet));
    s = await bloc.stream.firstWhere((SourceMutationState s) => done(s.status));
    expect(s.action, SourceMutationAction.archived);
  });

  test('CategoryMutationBloc: add, duplicate, delete', () async {
    final CategoryMutationBloc bloc = CategoryMutationBloc(
      repo: env.categories,
    );
    addTearDown(bloc.close);

    bloc.add(
      const CategoryMutationEvent.added(
        name: 'Bills',
        kind: CategoryKind.expense,
        icon: 'bolt',
        color: 3,
      ),
    );
    CategoryMutationState s = await bloc.stream.firstWhere(
      (CategoryMutationState s) => done(s.status),
    );
    expect(s.action, CategoryMutationAction.added);

    bloc.add(CategoryMutationEvent.edited(s.categoryId!, name: 'food'));
    s = await bloc.stream.firstWhere(
      (CategoryMutationState s) => done(s.status),
    );
    expect(s.error, isA<DuplicateNameException>());

    bloc.add(CategoryMutationEvent.deleted(env.food));
    s = await bloc.stream.firstWhere(
      (CategoryMutationState s) => done(s.status),
    );
    expect(s.action, CategoryMutationAction.deleted);
    expect(
      await env.categories.fetchByKind(CategoryKind.expense),
      hasLength(1),
    );
  });

  test('SettingsMutationBloc: theme, currency, erase', () async {
    final SettingsMutationBloc bloc = SettingsMutationBloc(repo: env.settings);
    addTearDown(bloc.close);

    bloc.add(const SettingsMutationEvent.themeChanged(ThemePreference.dark));
    await bloc.stream.firstWhere((SettingsMutationState s) => done(s.status));
    bloc.add(
      const SettingsMutationEvent.currencyChanged(code: 'NPR', symbol: 'रू'),
    );
    await bloc.stream.firstWhere(
      (SettingsMutationState s) =>
          s.action == SettingsMutationAction.currencyChanged,
    );
    SettingsEntry settings = await env.settings.fetch();
    expect(settings.themePreference, ThemePreference.dark);
    expect(settings.currencyCode, 'NPR');

    bloc.add(const SettingsMutationEvent.eraseAllRequested());
    await bloc.stream.firstWhere(
      (SettingsMutationState s) => s.action == SettingsMutationAction.erased,
    );
    settings = await env.settings.fetch();
    expect(settings.currencyCode, 'USD');
    expect(await env.sources.fetchActive(), isEmpty);
  });
}
