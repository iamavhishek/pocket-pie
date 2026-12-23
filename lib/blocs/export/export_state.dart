part of 'export_bloc.dart';

enum ExportStatus { loading, ready, exporting, done, failure }

@freezed
abstract class ExportState with _$ExportState {
  const factory ExportState({
    @Default(ExportStatus.loading) ExportStatus status,
    @Default(DatePreset.thisMonth) DatePreset preset,
    DateTime? customFrom,
    DateTime? customTo,

    /// Empty means all sources.
    @Default(<int>{}) Set<int> sourceIds,
    @Default(0) int count,
  }) = _ExportState;
}
