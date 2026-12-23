part of 'transaction_mutation_bloc.dart';

@freezed
sealed class TransactionMutationEvent with _$TransactionMutationEvent {
  /// Deletes a transaction and keeps it for Undo.
  const factory TransactionMutationEvent.deleted(int id) =
      TransactionMutationDeleted;

  /// Puts back the last deleted transaction (snackbar Undo).
  const factory TransactionMutationEvent.deleteUndone() =
      TransactionMutationDeleteUndone;

  /// Clears the result after the UI has shown it.
  const factory TransactionMutationEvent.resultCleared() =
      TransactionMutationResultCleared;
}
