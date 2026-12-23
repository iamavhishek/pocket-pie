part of 'home_bloc.dart';

enum HomeStatus { initial, loading, loaded, failure }

@freezed
abstract class HomeState with _$HomeState {
  const HomeState._();

  const factory HomeState({
    @Default(HomeStatus.initial) HomeStatus status,

    /// First day of the shown month; null before the first fetch.
    DateTime? month,

    /// Sum of all active source balances (not month-bound).
    @Default(0) int totalBalance,
    @Default(PeriodSummary(income: 0, expense: 0)) PeriodSummary summary,

    /// Expense totals per category, largest first (donut).
    @Default(<CategoryTotal>[]) List<CategoryTotal> spending,

    /// Income and expense of the shown month and the five before it,
    /// oldest first (chart).
    @Default(<MonthTotal>[]) List<MonthTotal> flow,
    @Default(<TransactionDetail>[]) List<TransactionDetail> recent,
    Object? error,
  }) = _HomeState;

  /// Nothing to show yet: first fetch still running.
  bool get isFirstLoad =>
      status == HomeStatus.initial ||
      (status == HomeStatus.loading && flow.isEmpty);

  /// No income or expense in the shown months (home-empty state).
  bool get isEmpty =>
      status == HomeStatus.loaded &&
      summary.income == 0 &&
      summary.expense == 0 &&
      recent.isEmpty &&
      flow.every((MonthTotal m) => m.income == 0 && m.expense == 0);
}
