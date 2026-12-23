import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/utils/money.dart';

/// User-facing text for a blocked write. Null [error] means unexpected.
String errorMessage(
  DbException? error, {
  String symbol = r'$',
}) => switch (error) {
  InvalidAmountException() => 'Enter an amount above ${formatMoney(0, symbol)}',
  InvalidNameException() => 'Enter a name.',
  DuplicateNameException(:final String name) =>
    'You already have a source named “$name”.',
  SameSourceTransferException() => 'Pick two different sources.',
  InsufficientBalanceException(
    :final String sourceName,
    :final int available,
  ) =>
    available <= 0
        ? '$sourceName has no money left. Only credit cards can go below '
              '${symbol}0.'
        : '$sourceName only has ${formatMoney(available, symbol)}. Lower the '
              'amount or pick another source.',
  SourceHasBalanceException(:final String sourceName, :final int balance) =>
    'Move the ${formatMoney(balance, symbol)} out of $sourceName first.',
  LastSourceException() => 'You need at least one source.',
  InactiveSourceException() => 'That source was removed.',
  InvalidCategoryException() => 'Pick a category.',
  NotFoundException() => 'It no longer exists.',
  InvalidBackupException() =>
    "That file isn't an Expense Manager backup. Pick another one.",
  null => 'Something went wrong. Try again.',
};
