import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/source/source_repo.dart';
import 'package:expense_manager_final/repositories/transaction/transaction_repo.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';

part 'home_bloc.freezed.dart';
part 'home_event.dart';
part 'home_state.dart';

/// Home overview for one month (query): total balance, month income and
/// expense, spending by category (donut), six months of totals (chart) and recent
/// transactions.
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc({
    required this._transactionRepo,
    required this._sourceRepo,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now,
       super(const HomeState()) {
    on<HomeFetched>(
      (HomeFetched e, Emitter<HomeState> emit) =>
          _fetch(emit, state.month ?? _monthOf(_now())),
    );
    on<HomeMonthChanged>(
      (HomeMonthChanged e, Emitter<HomeState> emit) =>
          _fetch(emit, _monthOf(e.month)),
    );
  }

  /// Transactions shown under "Recent".
  static const int recentCount = 5;

  /// Months in the cash flow chart.
  static const int flowMonths = 6;

  final TransactionRepo _transactionRepo;
  final SourceRepo _sourceRepo;
  final DateTime Function() _now;

  static DateTime _monthOf(DateTime d) => DateTime(d.year, d.month);

  Future<void> _fetch(Emitter<HomeState> emit, DateTime month) async {
    emit(state.copyWith(month: month, status: HomeStatus.loading, error: null));
    final DateTime next = DateTime(month.year, month.month + 1);
    final List<DateTime> months = <DateTime>[
      for (int i = flowMonths - 1; i >= 0; i--)
        DateTime(month.year, month.month - i),
    ];
    try {
      final (
        List<SourceWithBalance> sources,
        PeriodSummary summary,
        List<CategoryTotal> spending,
        List<PeriodSummary> flow,
        List<TransactionDetail> recent,
      ) = await (
        _sourceRepo.fetchActive(),
        _transactionRepo.fetchSummary(month, next),
        _transactionRepo.fetchCategoryTotals(CategoryKind.expense, month, next),
        <Future<PeriodSummary>>[
          for (final DateTime m in months)
            _transactionRepo.fetchSummary(m, DateTime(m.year, m.month + 1)),
        ].wait,
        _transactionRepo.fetchAll(
          TransactionFilter(from: month, to: next, limit: recentCount),
        ),
      ).wait;
      if (state.month != month) return;
      emit(
        state.copyWith(
          status: HomeStatus.loaded,
          totalBalance: sources.fold<int>(
            0,
            (int sum, SourceWithBalance s) => sum + s.balance,
          ),
          summary: summary,
          spending: spending,
          flow: <MonthTotal>[
            for (int i = 0; i < flowMonths; i++)
              (
                month: months[i],
                income: flow[i].income,
                expense: flow[i].expense,
              ),
          ],
          recent: recent,
        ),
      );
    } catch (e, stack) {
      if (state.month != month) return;
      addError(e, stack);
      emit(state.copyWith(status: HomeStatus.failure, error: e));
    }
  }
}
