import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/source/source_repo.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/tables.dart';

part 'source_mutation_bloc.freezed.dart';
part 'source_mutation_event.dart';
part 'source_mutation_state.dart';

/// Add, edit and remove sources (mutation). On success, refetch
/// SourceListBloc (and HomeBloc) from a BlocListener.
class SourceMutationBloc
    extends Bloc<SourceMutationEvent, SourceMutationState> {
  SourceMutationBloc({required this._repo})
    : super(const SourceMutationState()) {
    on<SourceMutationAdded>(
      (SourceMutationAdded e, Emitter<SourceMutationState> emit) => _run(
        emit,
        SourceMutationAction.added,
        () => _repo.add(
          name: e.name,
          type: e.type,
          openingBalance: e.openingBalance,
        ),
      ),
    );
    on<SourceMutationEdited>(
      (SourceMutationEdited e, Emitter<SourceMutationState> emit) =>
          _run(emit, SourceMutationAction.edited, () async {
            await _repo.edit(
              e.id,
              name: e.name,
              type: e.type,
              openingBalance: e.openingBalance,
            );
            return e.id;
          }),
    );
    on<SourceMutationArchived>(
      (SourceMutationArchived e, Emitter<SourceMutationState> emit) =>
          _run(emit, SourceMutationAction.archived, () async {
            await _repo.archive(e.id);
            return e.id;
          }),
    );
    on<SourceMutationResultCleared>(
      (SourceMutationResultCleared e, Emitter<SourceMutationState> emit) =>
          emit(const SourceMutationState()),
    );
  }

  final SourceRepo _repo;

  Future<void> _run(
    Emitter<SourceMutationState> emit,
    SourceMutationAction action,
    Future<int> Function() write,
  ) async {
    emit(const SourceMutationState(status: SourceMutationStatus.saving));
    try {
      final int id = await write();
      emit(
        SourceMutationState(
          status: SourceMutationStatus.success,
          action: action,
          sourceId: id,
        ),
      );
    } on DbException catch (e) {
      emit(SourceMutationState(status: SourceMutationStatus.failure, error: e));
    } catch (e, stack) {
      addError(e, stack);
      emit(const SourceMutationState(status: SourceMutationStatus.failure));
    }
  }
}
