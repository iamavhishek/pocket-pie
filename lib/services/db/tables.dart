import 'package:drift/drift.dart';

/// Kind of place money is kept. Only [credit] may go below zero.
enum SourceType { cash, bank, wallet, credit }

/// Whether a category groups spending or earning.
enum CategoryKind { expense, income }

/// Direction of a transaction.
///
/// * [expense]: money leaves `sourceId`.
/// * [income]: money enters `sourceId`.
/// * [transfer]: money moves from `sourceId` to `toSourceId`.
enum TransactionType { expense, income, transfer }

/// Light / dark preference. [system] follows the OS.
enum ThemePreference { system, light, dark }

/// Where money is kept (Cash, Bank account, Wallet, Credit card).
///
/// Amounts are stored in minor units (cents). Balances are never stored;
/// they are derived from [openingBalance] plus transactions. Removing a
/// source archives it so past transactions keep their reference.
@DataClassName('SourceEntry')
class Sources extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name =>
      text().withLength(min: 1, max: 40).collate(Collate.noCase)();
  TextColumn get type => textEnum<SourceType>()();
  IntColumn get openingBalance => integer().withDefault(const Constant(0))();
  BoolColumn get archived => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Spending or earning category.
///
/// [icon] is a design icon key (for example `food`, `car`). [color] is an
/// index into the category palette: 0 indigo, 1 purple, 2 amber, 3 teal,
/// 4 pink, 5 gray.
@DataClassName('CategoryEntry')
class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name =>
      text().withLength(min: 1, max: 32).collate(Collate.noCase)();
  TextColumn get kind => textEnum<CategoryKind>()();
  TextColumn get icon => text()();
  IntColumn get color => integer().withDefault(const Constant(0))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  List<Set<Column<Object>>> get uniqueKeys => <Set<Column<Object>>>[
    <Column<Object>>{name, kind},
  ];
}

/// A single expense, income or transfer. [amount] is always positive, in
/// minor units; [type] gives the direction.
@DataClassName('TransactionEntry')
@TableIndex(
  name: 'idx_transactions_occurred_at',
  columns: <Symbol>{#occurredAt},
)
@TableIndex(name: 'idx_transactions_source', columns: <Symbol>{#sourceId})
@TableIndex(name: 'idx_transactions_to_source', columns: <Symbol>{#toSourceId})
@TableIndex(name: 'idx_transactions_category', columns: <Symbol>{#categoryId})
class Transactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get type => textEnum<TransactionType>()();
  IntColumn get amount => integer()();

  /// Null for transfers, and for expenses/income whose category was deleted
  /// ("Uncategorized").
  IntColumn get categoryId => integer().nullable().references(
    Categories,
    #id,
    onDelete: KeyAction.setNull,
  )();

  /// Paid from (expense, transfer) or deposited to (income).
  IntColumn get sourceId => integer().references(Sources, #id)();

  /// Destination of a transfer; null otherwise.
  IntColumn get toSourceId => integer().nullable().references(Sources, #id)();

  TextColumn get note => text().withLength(max: 200).nullable()();
  DateTimeColumn get occurredAt => dateTime()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<String> get customConstraints => <String>[
    'CHECK (amount > 0)',
    "CHECK ((type = 'transfer' AND to_source_id IS NOT NULL "
        'AND to_source_id <> source_id AND category_id IS NULL) '
        "OR (type <> 'transfer' AND to_source_id IS NULL))",
  ];
}

/// Single-row app preferences (row id is always 1).
@DataClassName('SettingsEntry')
class AppSettings extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get currencyCode => text().withDefault(const Constant('USD'))();
  TextColumn get currencySymbol => text().withDefault(const Constant(r'$'))();
  TextColumn get themePreference =>
      textEnum<ThemePreference>().withDefault(const Constant('system'))();
  BoolColumn get reminderEnabled =>
      boolean().withDefault(const Constant(false))();

  /// Minutes after midnight, local time. 1200 = 8:00 PM.
  IntColumn get reminderMinutes =>
      integer().withDefault(const Constant(1200))();
  BoolColumn get appLockEnabled =>
      boolean().withDefault(const Constant(false))();
  IntColumn get lockAfterSeconds => integer().withDefault(const Constant(60))();
  BoolColumn get onboardingComplete =>
      boolean().withDefault(const Constant(false))();

  /// App lock also offers Face ID / fingerprint (the PIN always works).
  BoolColumn get biometricUnlock =>
      boolean().withDefault(const Constant(false))();

  /// Save a backup to the app's Files folder once a week (on app open).
  BoolColumn get autoBackup => boolean().withDefault(const Constant(false))();

  /// When the last backup was made; null if never.
  DateTimeColumn get lastBackupAt => dateTime().nullable()();

  /// Shown on the profile card in Settings; null until entered.
  TextColumn get profileName => text().withLength(max: 50).nullable()();
  TextColumn get profileEmail => text().withLength(max: 254).nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};

  @override
  List<String> get customConstraints => <String>['CHECK (id = 1)'];
}
