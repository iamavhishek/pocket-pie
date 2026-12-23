part of 'export_bloc.dart';

@freezed
sealed class ExportEvent with _$ExportEvent {
  const factory ExportEvent.started() = ExportStarted;

  const factory ExportEvent.presetChanged(DatePreset preset) =
      ExportPresetChanged;

  /// Custom range, [from, to).
  const factory ExportEvent.customRangeChanged({
    required DateTime from,
    required DateTime to,
  }) = ExportCustomRangeChanged;

  /// Empty means all sources.
  const factory ExportEvent.sourcesChanged(Set<int> sourceIds) =
      ExportSourcesChanged;

  const factory ExportEvent.exportRequested() = ExportRequested;
}
