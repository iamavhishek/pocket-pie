import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/tables.dart';

part 'db_models.freezed.dart';

/// An active source with its derived balance (minor units).
@freezed
abstract class SourceWithBalance with _$SourceWithBalance {
  const factory SourceWithBalance({
    required SourceEntry source,
    required int balance,

    /// Latest transaction from or to this source; null when unused.
    DateTime? lastUsedAt,
  }) = _SourceWithBalance;
}

/// Income and expense totals for a period. Transfers are excluded.
@freezed
abstract class PeriodSummary with _$PeriodSummary {
  const PeriodSummary._();

  const factory PeriodSummary({required int income, required int expense}) =
      _PeriodSummary;

  int get net => income - expense;
}

/// Total for one category in a period. [category] is null for
/// "Uncategorized" (its category was deleted).
@freezed
abstract class CategoryTotal with _$CategoryTotal {
  const factory CategoryTotal({
    required CategoryEntry? category,
    required int total,
    required int count,
  }) = _CategoryTotal;
}

/// Income and expense for one local calendar day. Transfers are excluded.
@freezed
abstract class DailyTotal with _$DailyTotal {
  const factory DailyTotal({
    required DateTime day,
    required int income,
    required int expense,
  }) = _DailyTotal;
}

/// Income and expense for one month. Transfers are excluded.
typedef MonthTotal = ({DateTime month, int income, int expense});

/// A transaction joined with the rows it points to, for lists and detail.
@freezed
abstract class TransactionDetail with _$TransactionDetail {
  const factory TransactionDetail({
    required TransactionEntry transaction,
    required SourceEntry source,
    SourceEntry? toSource,
    CategoryEntry? category,
  }) = _TransactionDetail;
}

/// Values for adding or editing a transaction. [amount] is in minor units.
@freezed
abstract class TransactionDraft with _$TransactionDraft {
  const factory TransactionDraft({
    required TransactionType type,
    required int amount,
    required int sourceId,
    required DateTime occurredAt,
    int? toSourceId,
    int? categoryId,
    String? note,
  }) = _TransactionDraft;
}

/// Activity order.
enum TransactionSort { newest, oldest, largest, smallest }

/// Activity filters. Null or empty fields don't filter.
///
/// [from] is inclusive and [to] is exclusive. [query] matches the note,
/// category name or source name.
@freezed
abstract class TransactionFilter with _$TransactionFilter {
  const factory TransactionFilter({
    @Default(<TransactionType>{}) Set<TransactionType> types,
    @Default(<int>{}) Set<int> categoryIds,
    @Default(<int>{}) Set<int> sourceIds,
    DateTime? from,
    DateTime? to,
    int? minAmount,
    int? maxAmount,
    String? query,
    @Default(TransactionSort.newest) TransactionSort sort,
    int? limit,
    @Default(0) int offset,
  }) = _TransactionFilter;
}

/// One starter category offered during onboarding.
@freezed
abstract class StarterCategory with _$StarterCategory {
  const factory StarterCategory({
    required String name,
    required CategoryKind kind,
    required String icon,
    required int color,
    required bool selectedByDefault,
  }) = _StarterCategory;
}

/// Everything collected in onboarding, saved in one go.
@freezed
abstract class OnboardingSetup with _$OnboardingSetup {
  const factory OnboardingSetup({
    required String currencyCode,
    required String currencySymbol,
    required String sourceName,
    required SourceType sourceType,
    required int openingBalance,
    required List<StarterCategory> categories,
    required bool reminderEnabled,
    required int reminderMinutes,
  }) = _OnboardingSetup;
}
