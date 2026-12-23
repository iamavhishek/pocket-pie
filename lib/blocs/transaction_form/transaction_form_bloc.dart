import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/transaction/transaction_repo.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/utils/amount_input.dart';

part 'transaction_form_bloc.freezed.dart';
part 'transaction_form_event.dart';
part 'transaction_form_state.dart';

/// Add / edit expense, income or transfer (mutation with form input).
/// Checks required fields before saving; the database checks the rest
/// (overdraft, same-source transfer…).
class TransactionFormBloc
    extends Bloc<TransactionFormEvent, TransactionFormState> {
  TransactionFormBloc({required this._repo, DateTime Function()? now})
    : _now = now ?? DateTime.now,
      super(const TransactionFormState()) {
    on<TransactionFormStarted>(_onStarted);
    on<TransactionFormTypeChanged>(_onTypeChanged);
    on<TransactionFormAmountChanged>(
      (TransactionFormAmountChanged e, Emitter<TransactionFormState> emit) =>
          _edit(
            emit,
            state.copyWith(amountText: e.text),
            TransactionFormField.amount,
          ),
    );
    on<TransactionFormCategorySelected>(
      (TransactionFormCategorySelected e, Emitter<TransactionFormState> emit) =>
          _edit(
            emit,
            state.copyWith(categoryId: e.categoryId),
            TransactionFormField.category,
          ),
    );
    on<TransactionFormSourceSelected>(
      (TransactionFormSourceSelected e, Emitter<TransactionFormState> emit) =>
          _edit(
            emit,
            state.copyWith(
              sourceId: e.sourceId,
              toSourceId: state.toSourceId == e.sourceId
                  ? null
                  : state.toSourceId,
            ),
            TransactionFormField.source,
          ),
    );
    on<TransactionFormToSourceSelected>(
      (TransactionFormToSourceSelected e, Emitter<TransactionFormState> emit) =>
          _edit(
            emit,
            state.copyWith(toSourceId: e.sourceId),
            TransactionFormField.toSource,
          ),
    );
    on<TransactionFormSourcesSwapped>(
      (TransactionFormSourcesSwapped e, Emitter<TransactionFormState> emit) =>
          _edit(
            emit,
            state.copyWith(
              sourceId: state.toSourceId,
              toSourceId: state.sourceId,
            ),
            null,
          ),
    );
    on<TransactionFormDateChanged>(
      (TransactionFormDateChanged e, Emitter<TransactionFormState> emit) =>
          _edit(emit, state.copyWith(occurredAt: e.date), null),
    );
    on<TransactionFormNoteChanged>(
      (TransactionFormNoteChanged e, Emitter<TransactionFormState> emit) =>
          _edit(emit, state.copyWith(note: e.note), null),
    );
    on<TransactionFormSubmitted>(_onSubmitted);
  }

  final TransactionRepo _repo;
  final DateTime Function() _now;

  Future<void> _onStarted(
    TransactionFormStarted event,
    Emitter<TransactionFormState> emit,
  ) async {
    final int? editId = event.editId;
    final int? loadId = editId ?? event.copyOfId;
    if (loadId == null) {
      emit(
        TransactionFormState(
          loadStatus: TransactionFormLoadStatus.loaded,
          type: event.type,
          sourceId: event.sourceId,
          occurredAt: _now(),
        ),
      );
      return;
    }
    emit(
      TransactionFormState(
        loadStatus: TransactionFormLoadStatus.loading,
        editingId: editId,
      ),
    );
    try {
      final TransactionDetail? detail = await _repo.fetchById(loadId);
      if (detail == null) {
        emit(
          state.copyWith(
            loadStatus: TransactionFormLoadStatus.failure,
            loadError: NotFoundException('Transaction', loadId),
          ),
        );
        return;
      }
      final TransactionEntry t = detail.transaction;
      emit(
        TransactionFormState(
          loadStatus: TransactionFormLoadStatus.loaded,
          editingId: editId,
          type: t.type,
          amountText: minorToAmountInput(t.amount),
          categoryId: t.categoryId,
          sourceId: t.sourceId,
          toSourceId: t.toSourceId,
          occurredAt: editId == null ? _now() : t.occurredAt,
          note: t.note ?? '',
        ),
      );
    } catch (e, stack) {
      addError(e, stack);
      emit(
        state.copyWith(
          loadStatus: TransactionFormLoadStatus.failure,
          loadError: e,
        ),
      );
    }
  }

  /// Expense ↔ income changes the category kind, so the category resets.
  /// Leaving transfer drops the destination.
  void _onTypeChanged(
    TransactionFormTypeChanged event,
    Emitter<TransactionFormState> emit,
  ) {
    if (event.type == state.type) return;
    emit(
      state.copyWith(
        type: event.type,
        categoryId: null,
        toSourceId: event.type == TransactionType.transfer
            ? state.toSourceId
            : null,
        missing: <TransactionFormField>{},
        status: TransactionFormStatus.idle,
        error: null,
      ),
    );
  }

  /// Applies an input change and clears that field's error.
  void _edit(
    Emitter<TransactionFormState> emit,
    TransactionFormState next,
    TransactionFormField? field,
  ) {
    final bool hadError = state.status == TransactionFormStatus.failure;
    emit(
      next.copyWith(
        missing: field == null
            ? next.missing
            : (<TransactionFormField>{...next.missing}..remove(field)),
        status: hadError ? TransactionFormStatus.idle : next.status,
        error: hadError ? null : next.error,
      ),
    );
  }

  Future<void> _onSubmitted(
    TransactionFormSubmitted event,
    Emitter<TransactionFormState> emit,
  ) async {
    if (state.isSaving) return;
    final Set<TransactionFormField> missing = state.missingFields;
    if (missing.isNotEmpty) {
      emit(
        state.copyWith(
          missing: missing,
          status: TransactionFormStatus.failure,
          error: null,
        ),
      );
      return;
    }
    final TransactionDraft draft = TransactionDraft(
      type: state.type,
      amount: state.amount,
      sourceId: state.sourceId!,
      toSourceId: state.isTransfer ? state.toSourceId : null,
      categoryId: state.isTransfer ? null : state.categoryId,
      note: state.note,
      occurredAt: state.occurredAt ?? _now(),
    );
    final int? editId = state.editingId;
    emit(state.copyWith(status: TransactionFormStatus.saving, error: null));
    try {
      final int id;
      if (editId == null) {
        id = await _repo.add(draft);
      } else {
        await _repo.edit(editId, draft);
        id = editId;
      }
      emit(state.copyWith(status: TransactionFormStatus.success, savedId: id));
    } on DbException catch (e) {
      emit(state.copyWith(status: TransactionFormStatus.failure, error: e));
    } catch (e, stack) {
      addError(e, stack);
      emit(state.copyWith(status: TransactionFormStatus.failure));
    }
  }
}
