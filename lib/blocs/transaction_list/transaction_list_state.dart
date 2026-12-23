part of 'transaction_list_bloc.dart';

enum TransactionListStatus { initial, loading, loaded, failure }

@freezed
abstract class TransactionListState with _$TransactionListState {
  const TransactionListState._();

  const factory TransactionListState({
    @Default(TransactionListStatus.initial) TransactionListStatus status,
    @Default(<TransactionDetail>[]) List<TransactionDetail> transactions,
    @Default(TransactionFilter()) TransactionFilter filter,
    Object? error,
  }) = _TransactionListState;

  bool get hasFilter => filter != const TransactionFilter();

  /// Nothing recorded yet (Activity empty state).
  bool get isEmpty =>
      status == TransactionListStatus.loaded &&
      transactions.isEmpty &&
      !hasFilter;

  /// Filters or search matched nothing (no-results state).
  bool get hasNoResults =>
      status == TransactionListStatus.loaded &&
      transactions.isEmpty &&
      hasFilter;
}
