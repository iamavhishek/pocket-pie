part of 'transaction_mutation_bloc.dart';

enum TransactionMutationStatus { idle, saving, success, failure }

enum TransactionMutationAction { deleted, restored }

@freezed
abstract class TransactionMutationState with _$TransactionMutationState {
  const TransactionMutationState._();

  const factory TransactionMutationState({
    @Default(TransactionMutationStatus.idle) TransactionMutationStatus status,

    /// The write that succeeded.
    TransactionMutationAction? action,

    /// The rule that blocked the write; null for an unexpected error.
    DbException? error,

    /// The last deleted row, kept until Undo or the next write.
    TransactionEntry? lastDeleted,
  }) = _TransactionMutationState;

  bool get canUndo => lastDeleted != null;
}
