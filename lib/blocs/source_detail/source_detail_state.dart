part of 'source_detail_bloc.dart';

enum SourceDetailStatus { initial, loading, loaded, failure }

@freezed
abstract class SourceDetailState with _$SourceDetailState {
  const factory SourceDetailState({
    @Default(SourceDetailStatus.initial) SourceDetailStatus status,
    SourceWithBalance? source,
    @Default(<TransactionDetail>[]) List<TransactionDetail> transactions,

    /// `NotFoundException` when the source no longer exists.
    Object? error,
  }) = _SourceDetailState;
}
