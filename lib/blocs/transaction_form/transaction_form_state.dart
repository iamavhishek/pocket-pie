part of 'transaction_form_bloc.dart';

enum TransactionFormLoadStatus { initial, loading, loaded, failure }

enum TransactionFormStatus { idle, saving, success, failure }

/// Fields that must be filled before saving.
enum TransactionFormField { amount, category, source, toSource }

@freezed
abstract class TransactionFormState with _$TransactionFormState {
  const TransactionFormState._();

  const factory TransactionFormState({
    /// Loading the transaction to edit; `loaded` right away for a new one.
    @Default(TransactionFormLoadStatus.initial)
    TransactionFormLoadStatus loadStatus,
    Object? loadError,

    /// Id of the transaction being edited; null when adding.
    int? editingId,
    @Default(TransactionType.expense) TransactionType type,

    /// Keypad text, e.g. "12.4". See `amount` for minor units.
    @Default('') String amountText,
    int? categoryId,
    int? sourceId,
    int? toSourceId,
    DateTime? occurredAt,
    @Default('') String note,

    /// Required fields left empty on submit (add-error state).
    @Default(<TransactionFormField>{}) Set<TransactionFormField> missing,
    @Default(TransactionFormStatus.idle) TransactionFormStatus status,

    /// The rule that blocked saving (overdraft → transfer-error state…);
    /// null for missing fields or an unexpected error.
    DbException? error,

    /// Id of the saved transaction, set with `TransactionFormStatus.success`.
    int? savedId,
  }) = _TransactionFormState;

  /// Amount in minor units (cents).
  int get amount => parseAmountMinor(amountText);

  bool get isEditing => editingId != null;

  bool get isTransfer => type == TransactionType.transfer;

  bool get isSaving => status == TransactionFormStatus.saving;

  /// Required fields that are still empty.
  Set<TransactionFormField> get missingFields => <TransactionFormField>{
    if (amount <= 0) TransactionFormField.amount,
    if (!isTransfer && categoryId == null) TransactionFormField.category,
    if (sourceId == null) TransactionFormField.source,
    if (isTransfer && toSourceId == null) TransactionFormField.toSource,
  };
}
