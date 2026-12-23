import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/repositories/export/export_repo.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/utils/date_ranges.dart';

part 'export_bloc.freezed.dart';
part 'export_event.dart';
part 'export_state.dart';

/// Export to CSV sheet: date range and sources, a live count, and the
/// export itself (file + share sheet).
class ExportBloc extends Bloc<ExportEvent, ExportState> {
  ExportBloc({required this._repo, DateTime Function()? now})
    : _now = now ?? DateTime.now,
      super(const ExportState()) {
    on<ExportStarted>(
      (ExportStarted e, Emitter<ExportState> emit) => _count(emit),
    );
    on<ExportPresetChanged>((ExportPresetChanged e, Emitter<ExportState> emit) {
      emit(state.copyWith(preset: e.preset));
      return _count(emit);
    });
    on<ExportCustomRangeChanged>((
      ExportCustomRangeChanged e,
      Emitter<ExportState> emit,
    ) {
      emit(
        state.copyWith(
          preset: DatePreset.custom,
          customFrom: e.from,
          customTo: e.to,
        ),
      );
      return _count(emit);
    });
    on<ExportSourcesChanged>((
      ExportSourcesChanged e,
      Emitter<ExportState> emit,
    ) {
      emit(state.copyWith(sourceIds: e.sourceIds));
      return _count(emit);
    });
    on<ExportRequested>(_onExport);
  }

  final ExportRepo _repo;
  final DateTime Function() _now;

  /// The filter for the current choices.
  TransactionFilter get filter {
    final DateRange r = state.preset == DatePreset.custom
        ? (from: state.customFrom, to: state.customTo)
        : rangeOf(state.preset, _now());
    return TransactionFilter(
      sourceIds: state.sourceIds,
      from: r.from,
      to: r.to,
    );
  }

  Future<void> _count(Emitter<ExportState> emit) async {
    try {
      final int n = await _repo.count(filter);
      emit(state.copyWith(count: n, status: ExportStatus.ready));
    } catch (e, stack) {
      addError(e, stack);
      emit(state.copyWith(status: ExportStatus.failure));
    }
  }

  Future<void> _onExport(ExportRequested e, Emitter<ExportState> emit) async {
    if (state.status == ExportStatus.exporting || state.count == 0) return;
    emit(state.copyWith(status: ExportStatus.exporting));
    try {
      final bool shared = await _repo.exportAndShare(filter);
      emit(
        state.copyWith(status: shared ? ExportStatus.done : ExportStatus.ready),
      );
    } catch (e, stack) {
      addError(e, stack);
      emit(state.copyWith(status: ExportStatus.failure));
    }
  }
}
