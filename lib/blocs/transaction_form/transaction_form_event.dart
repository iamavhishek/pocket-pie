part of 'transaction_form_bloc.dart';

@freezed
sealed class TransactionFormEvent with _$TransactionFormEvent {
  /// Opens the form. With [editId] it loads that transaction to edit;
  /// otherwise a new [type] entry, optionally preselecting [sourceId].
  const factory TransactionFormEvent.started({
    @Default(TransactionType.expense) TransactionType type,
    int? editId,
    int? sourceId,

    /// Prefills a new transaction from this one (Duplicate), dated now.
    int? copyOfId,
  }) = TransactionFormStarted;

  const factory TransactionFormEvent.typeChanged(TransactionType type) =
      TransactionFormTypeChanged;

  /// Amount text as typed ("12.4").
  const factory TransactionFormEvent.amountChanged(String text) =
      TransactionFormAmountChanged;

  const factory TransactionFormEvent.categorySelected(int categoryId) =
      TransactionFormCategorySelected;

  /// Paid from (expense, transfer) or deposited to (income).
  const factory TransactionFormEvent.sourceSelected(int sourceId) =
      TransactionFormSourceSelected;

  /// Transfer destination.
  const factory TransactionFormEvent.toSourceSelected(int sourceId) =
      TransactionFormToSourceSelected;

  /// Transfer From ↔ To.
  const factory TransactionFormEvent.sourcesSwapped() =
      TransactionFormSourcesSwapped;

  const factory TransactionFormEvent.dateChanged(DateTime date) =
      TransactionFormDateChanged;

  const factory TransactionFormEvent.noteChanged(String note) =
      TransactionFormNoteChanged;

  const factory TransactionFormEvent.submitted() = TransactionFormSubmitted;
}
