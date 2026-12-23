part of 'transaction_detail_bloc.dart';

enum TransactionDetailStatus { initial, loading, loaded, failure }

@freezed
abstract class TransactionDetailState with _$TransactionDetailState {
  const factory TransactionDetailState({
    @Default(TransactionDetailStatus.initial) TransactionDetailStatus status,
    TransactionDetail? detail,

    /// `NotFoundException` when the transaction no longer exists.
    Object? error,
  }) = _TransactionDetailState;
}
