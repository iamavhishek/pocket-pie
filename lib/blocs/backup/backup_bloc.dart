import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/backup/backup_models.dart';
import 'package:expense_manager_final/repositories/backup/backup_repo.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';

part 'backup_bloc.freezed.dart';
part 'backup_event.dart';
part 'backup_state.dart';

/// Backup & restore screen. Restore is two steps: pick a file
/// ([BackupState.pending] is set, the screen asks to confirm), then
/// confirm. After a restore the screen refreshes every app-wide bloc.
class BackupBloc extends Bloc<BackupEvent, BackupState> {
  BackupBloc({required this._repo}) : super(const BackupState()) {
    on<BackupFetched>(
      (BackupFetched e, Emitter<BackupState> emit) => _load(emit),
    );
    on<BackupBackUpRequested>(_onBackUp);
    on<BackupShareRequested>(_onShare);
    on<BackupRestorePicked>(_onPick);
    on<BackupRestoreConfirmed>(_onRestore);
    on<BackupRestoreCancelled>(
      (BackupRestoreCancelled e, Emitter<BackupState> emit) =>
          emit(state.copyWith(pending: null)),
    );
    on<BackupAutoChanged>(_onAuto);
    on<BackupResultCleared>(
      (BackupResultCleared e, Emitter<BackupState> emit) =>
          emit(state.copyWith(result: null, savedPath: null)),
    );
  }

  final BackupRepo _repo;

  Future<void> _load(Emitter<BackupState> emit) async {
    try {
      final BackupInfo info = await _repo.fetchInfo();
      emit(state.copyWith(status: BackupStatus.ready, info: info));
    } catch (e, stack) {
      addError(e, stack);
      emit(state.copyWith(status: BackupStatus.loadFailed));
    }
  }

  Future<void> _onBackUp(
    BackupBackUpRequested e,
    Emitter<BackupState> emit,
  ) async {
    if (state.busy) return;
    emit(
      state.copyWith(
        status: BackupStatus.backingUp,
        failedFile: null,
        progressDone: 0,
        progressTotal: state.info?.transactionCount ?? 0,
      ),
    );
    try {
      final String path = await _repo.backUp(
        onProgress: (int done, int total) {
          if (!emit.isDone) {
            emit(state.copyWith(progressDone: done, progressTotal: total));
          }
        },
      );
      final BackupInfo info = await _repo.fetchInfo();
      emit(
        state.copyWith(
          status: BackupStatus.ready,
          info: info,
          result: BackupResult.backedUp,
          savedPath: path,
        ),
      );
    } catch (e, stack) {
      addError(e, stack);
      emit(
        state.copyWith(
          status: BackupStatus.ready,
          result: BackupResult.backupFailed,
        ),
      );
    }
  }

  Future<void> _onShare(
    BackupShareRequested e,
    Emitter<BackupState> emit,
  ) async {
    try {
      await _repo.share(e.path);
    } catch (e, stack) {
      addError(e, stack);
    }
  }

  Future<void> _onPick(BackupRestorePicked e, Emitter<BackupState> emit) async {
    if (state.busy) return;
    try {
      final BackupFile? file = await _repo.pickFile();
      if (file != null) emit(state.copyWith(pending: file));
    } catch (e, stack) {
      addError(e, stack);
      emit(state.copyWith(result: BackupResult.pickFailed));
    }
  }

  Future<void> _onRestore(
    BackupRestoreConfirmed e,
    Emitter<BackupState> emit,
  ) async {
    final BackupFile? file = state.pending;
    if (file == null || state.busy) return;
    emit(
      state.copyWith(
        status: BackupStatus.restoring,
        pending: null,
        failedFile: null,
      ),
    );
    try {
      await _repo.restore(file);
      final BackupInfo info = await _repo.fetchInfo();
      emit(
        state.copyWith(
          status: BackupStatus.ready,
          info: info,
          result: BackupResult.restored,
        ),
      );
    } on InvalidBackupException {
      emit(state.copyWith(status: BackupStatus.ready, failedFile: file.name));
    } catch (e, stack) {
      addError(e, stack);
      emit(state.copyWith(status: BackupStatus.ready, failedFile: file.name));
    }
  }

  Future<void> _onAuto(BackupAutoChanged e, Emitter<BackupState> emit) async {
    final BackupInfo? info = state.info;
    if (info == null) return;
    emit(state.copyWith(info: info.copyWith(autoBackup: e.enabled)));
    try {
      await _repo.setAutoBackup(e.enabled);
    } catch (err, stack) {
      addError(err, stack);
      emit(state.copyWith(info: info, result: BackupResult.saveFailed));
    }
  }
}
