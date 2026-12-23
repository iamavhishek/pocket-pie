import 'package:flutter_test/flutter_test.dart';

import 'package:expense_manager_final/blocs/category_list/category_list_bloc.dart';
import 'package:expense_manager_final/blocs/home/home_bloc.dart';
import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/blocs/source_detail/source_detail_bloc.dart';
import 'package:expense_manager_final/blocs/source_list/source_list_bloc.dart';
import 'package:expense_manager_final/blocs/transaction_detail/transaction_detail_bloc.dart';
import 'package:expense_manager_final/blocs/transaction_list/transaction_list_bloc.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';

import '../helpers/test_env.dart';

void main() {
  late TestEnv env;

  setUp(() async => env = await TestEnv.create());
  tearDown(() => env.close());

  test('TransactionListBloc: empty, filter, no results', () async {
    final TransactionListBloc bloc = TransactionListBloc(
      repo: env.transactions,
    );
    addTearDown(bloc.close);

    bloc.add(const TransactionListEvent.fetched());
    TransactionListState s = await bloc.stream.firstWhere(
      (TransactionListState s) => s.status == TransactionListStatus.loaded,
    );
    expect(s.isEmpty, isTrue);

    await env.transactions.add(env.expense(500, note: 'Lunch'));
    await env.transactions.add(env.expense(600, note: 'Taxi'));
    bloc.add(const TransactionListEvent.fetched());
    s = await bloc.stream.firstWhere(
      (TransactionListState s) => s.transactions.length == 2,
    );

    bloc.add(
      const TransactionListEvent.filterChanged(TransactionFilter(query: 'zzz')),
    );
    s = await bloc.stream.firstWhere(
      (TransactionListState s) =>
          s.status == TransactionListStatus.loaded && s.transactions.isEmpty,
    );
    expect(s.hasNoResults, isTrue);
    expect(s.isEmpty, isFalse);
  });

  test('TransactionDetailBloc: loads, then not found', () async {
    final TransactionDetailBloc bloc = TransactionDetailBloc(
      repo: env.transactions,
    );
    addTearDown(bloc.close);
    final int id = await env.transactions.add(env.expense(500));

    bloc.add(TransactionDetailEvent.fetched(id));
    TransactionDetailState s = await bloc.stream.firstWhere(
      (TransactionDetailState s) => s.status == TransactionDetailStatus.loaded,
    );
    expect(s.detail!.source.name, 'Cash');
    expect(s.detail!.category!.name, 'Food');

    bloc.add(const TransactionDetailEvent.fetched(999));
    s = await bloc.stream.firstWhere(
      (TransactionDetailState s) => s.status == TransactionDetailStatus.failure,
    );
    expect(s.error, isA<NotFoundException>());
  });

  test('HomeBloc: month totals, donut, chart, recent', () async {
    final HomeBloc bloc = HomeBloc(
      transactionRepo: env.transactions,
      sourceRepo: env.sources,
      now: () => DateTime(2026, 12, 5),
    );
    addTearDown(bloc.close);

    bloc.add(const HomeEvent.fetched());
    HomeState s = await bloc.stream.firstWhere(
      (HomeState s) => s.status == HomeStatus.loaded,
    );
    expect(s.month, DateTime(2026, 12));
    expect(s.isEmpty, isTrue);
    expect(s.totalBalance, 10000);

    await env.transactions.add(env.expense(1240));
    await env.transactions.add(
      TransactionDraft(
        type: TransactionType.income,
        amount: 5000,
        sourceId: env.cash,
        categoryId: env.salary,
        occurredAt: TestEnv.day,
      ),
    );
    bloc.add(const HomeEvent.fetched());
    s = await bloc.stream.firstWhere(
      (HomeState s) => s.status == HomeStatus.loaded && !s.isEmpty,
    );
    expect(s.summary, const PeriodSummary(income: 5000, expense: 1240));
    expect(s.totalBalance, 13760);
    expect(s.spending.single.total, 1240);
    expect(s.flow.length, HomeBloc.flowMonths);
    expect(s.flow.last, (
      month: DateTime(2026, 12),
      income: 5000,
      expense: 1240,
    ));
    expect(s.recent.length, 2);

    bloc.add(HomeEvent.monthChanged(DateTime(2026, 11, 20)));
    s = await bloc.stream.firstWhere(
      (HomeState s) =>
          s.status == HomeStatus.loaded && s.month == DateTime(2026, 11),
    );
    expect(s.isEmpty, isTrue);
    expect(s.totalBalance, 13760, reason: 'balance is not month-bound');
  });

  test('SourceListBloc and SourceDetailBloc', () async {
    final SourceListBloc list = SourceListBloc(repo: env.sources);
    final SourceDetailBloc detail = SourceDetailBloc(
      sourceRepo: env.sources,
      transactionRepo: env.transactions,
    );
    addTearDown(list.close);
    addTearDown(detail.close);
    await env.transactions.add(env.expense(500));

    list.add(const SourceListEvent.fetched());
    final SourceListState ls = await list.stream.firstWhere(
      (SourceListState s) => s.status == SourceListStatus.loaded,
    );
    expect(ls.sources.length, 2);
    expect(ls.totalBalance, 9500);
    expect(ls.byId(env.cash)!.balance, 9500);

    detail.add(SourceDetailEvent.fetched(env.cash));
    final SourceDetailState ds = await detail.stream.firstWhere(
      (SourceDetailState s) => s.status == SourceDetailStatus.loaded,
    );
    expect(ds.source!.balance, 9500);
    expect(ds.transactions.length, 1);
  });

  test('CategoryListBloc: both kinds, tabs, usage', () async {
    final CategoryListBloc bloc = CategoryListBloc(repo: env.categories);
    addTearDown(bloc.close);
    await env.transactions.add(env.expense(500));

    bloc.add(const CategoryListEvent.fetched());
    CategoryListState s = await bloc.stream.firstWhere(
      (CategoryListState s) => s.status == CategoryListStatus.loaded,
    );
    expect(s.visible.single.name, 'Food');
    expect(s.usageOf(env.food), 1);

    bloc.add(const CategoryListEvent.kindChanged(CategoryKind.income));
    s = await bloc.stream.firstWhere(
      (CategoryListState s) => s.kind == CategoryKind.income,
    );
    expect(s.visible.single.name, 'Salary');
  });

  test('SettingsBloc', () async {
    final SettingsBloc bloc = SettingsBloc(repo: env.settings);
    addTearDown(bloc.close);
    expect(bloc.state.theme, ThemePreference.system);

    bloc.add(const SettingsEvent.fetched());
    final SettingsState s = await bloc.stream.firstWhere(
      (SettingsState s) => s.status == SettingsStatus.loaded,
    );
    expect(s.currencySymbol, r'$');
    expect(s.onboardingComplete, isFalse);
  });
}
