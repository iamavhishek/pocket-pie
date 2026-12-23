part of 'transaction_list_bloc.dart';

@freezed
sealed class TransactionListEvent with _$TransactionListEvent {
  /// Fetches with the current filter (screen open, pull to refresh, after
  /// a write).
  const factory TransactionListEvent.fetched() = TransactionListFetched;

  /// Replaces the filter and fetches. Clear with `TransactionFilter()`.
  const factory TransactionListEvent.filterChanged(TransactionFilter filter) =
      TransactionListFilterChanged;
}
