import 'package:drift/drift.dart';

import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';

part 'transactions_dao.g.dart';

/// Expenses, income and transfers, plus the totals Home and charts need.
@DriftAccessor(tables: <Type>[Transactions, Sources, Categories])
class TransactionsDao extends DatabaseAccessor<AppDatabase>
    with _$TransactionsDaoMixin {
  TransactionsDao(super.attachedDatabase);

  static const int maxNoteLength = 200;

  // ---------------------------------------------------------------- writes

  /// Adds a transaction and returns its id.
  ///
  /// Throws [InvalidAmountException], [InvalidCategoryException],
  /// [SameSourceTransferException], [InactiveSourceException],
  /// [NotFoundException], or [InsufficientBalanceException] when a
  /// non-credit source would go below zero.
  Future<int> add(TransactionDraft draft) => transaction(() async {
    await _validate(draft);
    final int id = await into(transactions).insert(_companion(draft));
    await attachedDatabase.ensureNotOverdrawn(
      _sourcesOf(draft.sourceId, draft.toSourceId),
      changedTransactionId: id,
    );
    return id;
  });

  /// Replaces transaction [id] with [draft]. Same checks as [add]; the old
  /// values don't count against the balance.
  Future<void> edit(int id, TransactionDraft draft) => transaction(() async {
    final TransactionEntry old = await _get(id);
    await _validate(draft, previous: old);
    await (update(transactions)
          ..where(($TransactionsTable t) => t.id.equals(id)))
        .write(_companion(draft));
    await attachedDatabase.ensureNotOverdrawn(<int>[
      ..._sourcesOf(old.sourceId, old.toSourceId),
      ..._sourcesOf(draft.sourceId, draft.toSourceId),
    ], changedTransactionId: id);
  });

  /// Deletes transaction [id] and returns the deleted row (for Undo via
  /// [restore]).
  ///
  /// Throws [InsufficientBalanceException] when removing income or an
  /// incoming transfer would leave a non-credit source below zero.
  Future<TransactionEntry> remove(int id) => transaction(() async {
    final TransactionEntry old = await _get(id);
    await (delete(
      transactions,
    )..where(($TransactionsTable t) => t.id.equals(id))).go();
    await attachedDatabase.ensureNotOverdrawn(
      _sourcesOf(old.sourceId, old.toSourceId),
    );
    return old;
  });

  /// Puts back a row returned by [remove], with its original id.
  Future<void> restore(TransactionEntry entry) => transaction(() async {
    await into(transactions).insert(entry);
    await attachedDatabase.ensureNotOverdrawn(
      _sourcesOf(entry.sourceId, entry.toSourceId),
    );
  });

  // ----------------------------------------------------------------- reads

  /// Activity list, newest first, filtered by [filter].
  Future<List<TransactionDetail>> getFiltered([
    TransactionFilter filter = const TransactionFilter(),
  ]) => _filtered(filter).get();

  /// One transaction with its source, destination and category.
  Future<TransactionDetail?> getById(int id) =>
      _joined((_JoinAliases a) => a.tx.id.equals(id)).getSingleOrNull();

  /// Income and expense totals in [from, to). Transfers are excluded.
  Future<PeriodSummary> getSummary(DateTime from, DateTime to) async {
    final Expression<int> income = _sumOf(TransactionType.income);
    final Expression<int> expense = _sumOf(TransactionType.expense);
    final JoinedSelectStatement<HasResultSet, dynamic> q =
        selectOnly(transactions)
          ..addColumns(<Expression<Object>>[income, expense])
          ..where(_inRange(from, to));
    final TypedResult r = await q.getSingle();
    return PeriodSummary(
      income: r.read(income) ?? 0,
      expense: r.read(expense) ?? 0,
    );
  }

  /// Totals per category of [kind] in [from, to), largest first. A null
  /// category is "Uncategorized".
  Future<List<CategoryTotal>> getCategoryTotals(
    CategoryKind kind,
    DateTime from,
    DateTime to,
  ) async {
    final Expression<int> total = coalesce<int>(<Expression<int>>[
      transactions.amount.sum(),
      const Constant<int>(0),
    ]);
    final Expression<int> count = transactions.id.count();
    final TransactionType type = kind == CategoryKind.expense
        ? TransactionType.expense
        : TransactionType.income;
    final Expression<int> categoryId = transactions.categoryId;
    final JoinedSelectStatement<HasResultSet, dynamic> q =
        selectOnly(transactions)
          ..addColumns(<Expression<Object>>[categoryId, total, count])
          ..where(transactions.type.equalsValue(type) & _inRange(from, to))
          ..groupBy(<Expression<Object>>[categoryId])
          ..orderBy(<OrderingTerm>[OrderingTerm.desc(total)]);
    final List<TypedResult> rows = await q.get();
    final List<int> ids = <int>[
      for (final TypedResult r in rows) ?r.read(categoryId),
    ];
    final Map<int, CategoryEntry> byId = <int, CategoryEntry>{
      for (final CategoryEntry c in await (select(
        categories,
      )..where(($CategoriesTable c) => c.id.isIn(ids))).get())
        c.id: c,
    };
    return <CategoryTotal>[
      for (final TypedResult r in rows)
        CategoryTotal(
          category: byId[r.read(categoryId)],
          total: r.read(total) ?? 0,
          count: r.read(count) ?? 0,
        ),
    ];
  }

  /// Income and expense per local day in [from, to), oldest first. Days
  /// with no transactions are left out.
  Future<List<DailyTotal>> getDailyTotals(DateTime from, DateTime to) =>
      customSelect(
        '''
SELECT date(occurred_at, 'unixepoch', 'localtime') AS day,
  COALESCE(SUM(CASE WHEN type = 'income' THEN amount END), 0) AS income,
  COALESCE(SUM(CASE WHEN type = 'expense' THEN amount END), 0) AS expense
FROM transactions
WHERE type <> 'transfer' AND occurred_at >= ?1 AND occurred_at < ?2
GROUP BY day ORDER BY day''',
        variables: <Variable<Object>>[
          Variable<DateTime>(from),
          Variable<DateTime>(to),
        ],
        readsFrom: <ResultSetImplementation<dynamic, dynamic>>{transactions},
      ).get().then(
        (List<QueryRow> rows) => <DailyTotal>[
          for (final QueryRow r in rows)
            DailyTotal(
              day: DateTime.parse(r.read<String>('day')),
              income: r.read<int>('income'),
              expense: r.read<int>('expense'),
            ),
        ],
      );

  /// CSV of transactions matching [filter] (header row first). Amounts are
  /// in major units with two decimals; expenses and outgoing transfers are
  /// negative.
  Future<String> exportCsv([
    TransactionFilter filter = const TransactionFilter(),
  ]) async {
    final List<TransactionDetail> rows = await getFiltered(
      filter.copyWith(limit: null, offset: 0),
    );
    final StringBuffer out = StringBuffer(
      'Date,Type,Amount,Category,Source,To source,Note\n',
    );
    for (final TransactionDetail d in rows) {
      final TransactionEntry t = d.transaction;
      final int signed = t.type == TransactionType.income
          ? t.amount
          : -t.amount;
      out.writeln(
        <String>[
          t.occurredAt.toIso8601String(),
          t.type.name,
          _major(signed),
          d.category?.name ??
              (t.type == TransactionType.transfer ? '' : 'Uncategorized'),
          d.source.name,
          d.toSource?.name ?? '',
          t.note ?? '',
        ].map(_csvCell).join(','),
      );
    }
    return out.toString();
  }

  // --------------------------------------------------------------- helpers

  Selectable<TransactionDetail> _filtered(TransactionFilter f) => _joined(
    (_JoinAliases a) {
      final List<Expression<bool>> parts = <Expression<bool>>[
        if (f.types.isNotEmpty) a.tx.type.isInValues(f.types),
        if (f.categoryIds.isNotEmpty) a.tx.categoryId.isIn(f.categoryIds),
        if (f.sourceIds.isNotEmpty)
          a.tx.sourceId.isIn(f.sourceIds) | a.tx.toSourceId.isIn(f.sourceIds),
        if (f.from != null) a.tx.occurredAt.isBiggerOrEqualValue(f.from!),
        if (f.to != null) a.tx.occurredAt.isSmallerThanValue(f.to!),
        if (f.minAmount != null) a.tx.amount.isBiggerOrEqualValue(f.minAmount!),
        if (f.maxAmount != null)
          a.tx.amount.isSmallerOrEqualValue(f.maxAmount!),
      ];
      final String q = f.query?.trim() ?? '';
      if (q.isNotEmpty) {
        final String pattern =
            '%${q.replaceAll(r'\', r'\\').replaceAll('%', r'\%').replaceAll('_', r'\_')}%';
        parts.add(
          a.tx.note.like(pattern, escapeChar: r'\') |
              a.category.name.like(pattern, escapeChar: r'\') |
              a.source.name.like(pattern, escapeChar: r'\') |
              a.toSource.name.like(pattern, escapeChar: r'\'),
        );
      }
      return parts.isEmpty ? const Constant<bool>(true) : Expression.and(parts);
    },
    limit: f.limit,
    offset: f.offset,
    sort: f.sort,
  );

  Selectable<TransactionDetail> _joined(
    Expression<bool> Function(_JoinAliases a) where, {
    int? limit,
    int offset = 0,
    TransactionSort sort = TransactionSort.newest,
  }) {
    final _JoinAliases a = _JoinAliases(
      tx: transactions,
      source: sources,
      toSource: alias(sources, 'to_source'),
      category: categories,
    );
    final JoinedSelectStatement<HasResultSet, dynamic> q =
        select(transactions).join(<Join<HasResultSet, dynamic>>[
            innerJoin(a.source, a.source.id.equalsExp(a.tx.sourceId)),
            leftOuterJoin(a.toSource, a.toSource.id.equalsExp(a.tx.toSourceId)),
            leftOuterJoin(a.category, a.category.id.equalsExp(a.tx.categoryId)),
          ])
          ..where(where(a))
          ..orderBy(<OrderingTerm>[
            if (sort == TransactionSort.largest) OrderingTerm.desc(a.tx.amount),
            if (sort == TransactionSort.smallest) OrderingTerm.asc(a.tx.amount),
            if (sort == TransactionSort.oldest) ...<OrderingTerm>[
              OrderingTerm.asc(a.tx.occurredAt),
              OrderingTerm.asc(a.tx.id),
            ] else ...<OrderingTerm>[
              OrderingTerm.desc(a.tx.occurredAt),
              OrderingTerm.desc(a.tx.id),
            ],
          ]);
    if (limit != null) q.limit(limit, offset: offset);
    return q.map(
      (TypedResult r) => TransactionDetail(
        transaction: r.readTable(a.tx),
        source: r.readTable(a.source),
        toSource: r.readTableOrNull(a.toSource),
        category: r.readTableOrNull(a.category),
      ),
    );
  }

  Expression<int> _sumOf(TransactionType type) =>
      coalesce<int>(<Expression<int>>[
        CaseWhenExpression<int>(
          cases: <CaseWhen<bool, int>>[
            CaseWhen<bool, int>(
              transactions.type.equalsValue(type),
              then: transactions.amount,
            ),
          ],
        ).sum(),
        const Constant<int>(0),
      ]);

  Expression<bool> _inRange(DateTime from, DateTime to) =>
      transactions.occurredAt.isBiggerOrEqualValue(from) &
      transactions.occurredAt.isSmallerThanValue(to);

  List<int> _sourcesOf(int sourceId, int? toSourceId) => <int>[
    sourceId,
    ?toSourceId,
  ];

  TransactionsCompanion _companion(TransactionDraft d) => TransactionsCompanion(
    type: Value<TransactionType>(d.type),
    amount: Value<int>(d.amount),
    sourceId: Value<int>(d.sourceId),
    toSourceId: Value<int?>(d.toSourceId),
    categoryId: Value<int?>(d.categoryId),
    note: Value<String?>(_cleanNote(d.note)),
    occurredAt: Value<DateTime>(d.occurredAt),
  );

  String? _cleanNote(String? note) {
    final String clean = note?.trim() ?? '';
    if (clean.isEmpty) return null;
    return clean.length > maxNoteLength
        ? clean.substring(0, maxNoteLength)
        : clean;
  }

  Future<TransactionEntry> _get(int id) async {
    final TransactionEntry? row = await (select(
      transactions,
    )..where(($TransactionsTable t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) throw NotFoundException('Transaction', id);
    return row;
  }

  /// Checks [d] before writing. [previous] is the row being edited: its
  /// archived source and missing category are allowed to stay.
  Future<void> _validate(
    TransactionDraft d, {
    TransactionEntry? previous,
  }) async {
    if (d.amount <= 0) throw InvalidAmountException(d.amount);

    if (d.type == TransactionType.transfer) {
      if (d.categoryId != null) throw InvalidCategoryException(d.categoryId);
      if (d.toSourceId == null || d.toSourceId == d.sourceId) {
        throw const SameSourceTransferException();
      }
    } else {
      if (d.toSourceId != null) throw const SameSourceTransferException();
      final bool keepsUncategorized =
          previous != null &&
          previous.categoryId == null &&
          previous.type == d.type &&
          d.categoryId == null;
      if (!keepsUncategorized) {
        if (d.categoryId == null) throw const InvalidCategoryException(null);
        final CategoryEntry? category =
            await (select(categories)
                  ..where(($CategoriesTable c) => c.id.equals(d.categoryId!)))
                .getSingleOrNull();
        final CategoryKind expected = d.type == TransactionType.expense
            ? CategoryKind.expense
            : CategoryKind.income;
        if (category == null || category.kind != expected) {
          throw InvalidCategoryException(d.categoryId);
        }
      }
    }

    final Set<int> previousSources = previous == null
        ? <int>{}
        : _sourcesOf(previous.sourceId, previous.toSourceId).toSet();
    for (final int id in _sourcesOf(d.sourceId, d.toSourceId)) {
      final SourceEntry? source = await (select(
        sources,
      )..where(($SourcesTable s) => s.id.equals(id))).getSingleOrNull();
      if (source == null) throw NotFoundException('Source', id);
      if (source.archived && !previousSources.contains(id)) {
        throw InactiveSourceException(id);
      }
    }
  }

  static String _major(int minor) {
    final String sign = minor < 0 ? '-' : '';
    final int abs = minor.abs();
    return '$sign${abs ~/ 100}.${(abs % 100).toString().padLeft(2, '0')}';
  }

  static String _csvCell(String value) {
    if (!value.contains(RegExp(r'[",\n\r]'))) return value;
    return '"${value.replaceAll('"', '""')}"';
  }
}

/// Table aliases used by the joined Activity query.
class _JoinAliases {
  const _JoinAliases({
    required this.tx,
    required this.source,
    required this.toSource,
    required this.category,
  });

  final $TransactionsTable tx;
  final $SourcesTable source;
  final $SourcesTable toSource;
  final $CategoriesTable category;
}
