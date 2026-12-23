part of 'source_list_bloc.dart';

enum SourceListStatus { initial, loading, loaded, failure }

@freezed
abstract class SourceListState with _$SourceListState {
  const SourceListState._();

  const factory SourceListState({
    @Default(SourceListStatus.initial) SourceListStatus status,
    @Default(<SourceWithBalance>[]) List<SourceWithBalance> sources,
    Object? error,
  }) = _SourceListState;

  int get totalBalance =>
      sources.fold<int>(0, (int sum, SourceWithBalance s) => sum + s.balance);

  SourceWithBalance? byId(int id) {
    for (final SourceWithBalance s in sources) {
      if (s.source.id == id) return s;
    }
    return null;
  }
}
