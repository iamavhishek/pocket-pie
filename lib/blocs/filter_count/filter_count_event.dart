part of 'filter_count_bloc.dart';

@freezed
sealed class FilterCountEvent with _$FilterCountEvent {
  /// Counts the transactions that match [filter].
  const factory FilterCountEvent.requested(TransactionFilter filter) =
      FilterCountRequested;
}
