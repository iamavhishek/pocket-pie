part of 'source_detail_bloc.dart';

@freezed
sealed class SourceDetailEvent with _$SourceDetailEvent {
  /// Loads source [id] and its transactions (incoming transfers included).
  const factory SourceDetailEvent.fetched(int id) = SourceDetailFetched;
}
