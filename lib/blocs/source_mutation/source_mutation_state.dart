part of 'source_mutation_bloc.dart';

enum SourceMutationStatus { idle, saving, success, failure }

enum SourceMutationAction { added, edited, archived }

@freezed
abstract class SourceMutationState with _$SourceMutationState {
  const factory SourceMutationState({
    @Default(SourceMutationStatus.idle) SourceMutationStatus status,
    SourceMutationAction? action,

    /// Id of the added / edited / archived source.
    int? sourceId,

    /// `DuplicateNameException`, `InvalidNameException`,
    /// `SourceHasBalanceException`, `LastSourceException`…; null for an
    /// unexpected error.
    DbException? error,
  }) = _SourceMutationState;
}
