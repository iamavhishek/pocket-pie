part of 'source_mutation_bloc.dart';

@freezed
sealed class SourceMutationEvent with _$SourceMutationEvent {
  /// Only credit sources may open below zero.
  const factory SourceMutationEvent.added({
    required String name,
    required SourceType type,
    @Default(0) int openingBalance,
  }) = SourceMutationAdded;

  /// Fields left null keep their value.
  const factory SourceMutationEvent.edited(
    int id, {
    String? name,
    SourceType? type,
    int? openingBalance,
  }) = SourceMutationEdited;

  /// Removes the source. Fails with `SourceHasBalanceException` unless the
  /// balance is zero (remove-blocked dialog).
  const factory SourceMutationEvent.archived(int id) = SourceMutationArchived;

  const factory SourceMutationEvent.resultCleared() =
      SourceMutationResultCleared;
}
