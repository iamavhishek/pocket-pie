part of 'transaction_detail_bloc.dart';

@freezed
sealed class TransactionDetailEvent with _$TransactionDetailEvent {
  /// Loads transaction [id] (detail screen, edit prefill, after a write).
  const factory TransactionDetailEvent.fetched(int id) =
      TransactionDetailFetched;
}
