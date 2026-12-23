part of 'source_list_bloc.dart';

@freezed
sealed class SourceListEvent with _$SourceListEvent {
  const factory SourceListEvent.fetched() = SourceListFetched;
}
