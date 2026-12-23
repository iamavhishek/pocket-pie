/// Rule violations raised by the database layer. Blocs map these to the
/// error states shown in the design (field errors, blocking dialogs).
sealed class DbException implements Exception {
  const DbException();
}

/// Amount must be above zero (or not negative for a non-credit opening
/// balance).
final class InvalidAmountException extends DbException {
  const InvalidAmountException(this.amount);
  final int amount;

  @override
  String toString() => 'InvalidAmountException(amount: $amount)';
}

/// Name is empty after trimming, or too long.
final class InvalidNameException extends DbException {
  const InvalidNameException(this.name);
  final String name;

  @override
  String toString() => 'InvalidNameException(name: "$name")';
}

/// Another active source, or another category of the same kind, already
/// uses this name (case-insensitive).
final class DuplicateNameException extends DbException {
  const DuplicateNameException(this.name);
  final String name;

  @override
  String toString() => 'DuplicateNameException(name: "$name")';
}

/// A transfer's From and To are the same source.
final class SameSourceTransferException extends DbException {
  const SameSourceTransferException();

  @override
  String toString() => 'SameSourceTransferException()';
}

/// The outflow would take a non-credit source below zero.
final class InsufficientBalanceException extends DbException {
  const InsufficientBalanceException({
    required this.sourceName,
    required this.available,
  });
  final String sourceName;

  /// Balance the source has without this transaction, in minor units.
  /// For a blocked delete this is the (negative) balance it would be left
  /// with.
  final int available;

  @override
  String toString() =>
      'InsufficientBalanceException(source: "$sourceName", available: $available)';
}

/// A source can only be removed once its balance is zero.
final class SourceHasBalanceException extends DbException {
  const SourceHasBalanceException({
    required this.sourceName,
    required this.balance,
  });
  final String sourceName;
  final int balance;

  @override
  String toString() =>
      'SourceHasBalanceException(source: "$sourceName", balance: $balance)';
}

/// At least one active source must remain.
final class LastSourceException extends DbException {
  const LastSourceException();

  @override
  String toString() => 'LastSourceException()';
}

/// The source was removed (archived) and can't take new transactions.
final class InactiveSourceException extends DbException {
  const InactiveSourceException(this.sourceId);
  final int sourceId;

  @override
  String toString() => 'InactiveSourceException(sourceId: $sourceId)';
}

/// The category doesn't match the transaction (e.g. an income category on
/// an expense, or any category on a transfer).
final class InvalidCategoryException extends DbException {
  const InvalidCategoryException(this.categoryId);
  final int? categoryId;

  @override
  String toString() => 'InvalidCategoryException(categoryId: $categoryId)';
}

/// No row with this id.
final class NotFoundException extends DbException {
  const NotFoundException(this.entity, this.id);
  final String entity;
  final int id;

  @override
  String toString() => 'NotFoundException($entity #$id)';
}

/// The picked file is not a backup of this app (or is from a newer
/// version).
final class InvalidBackupException extends DbException {
  const InvalidBackupException();
}
