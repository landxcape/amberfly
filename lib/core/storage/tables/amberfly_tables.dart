import 'package:drift/drift.dart';

class Currencies extends Table {
  TextColumn get id => text()();
  TextColumn get code => text().unique()();
  TextColumn get name => text()();
  TextColumn get symbol => text()();
  IntColumn get decimalPlaces => integer().withDefault(const Constant(2))();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  BoolColumn get isPrimary => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAt => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Accounts extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get type => text()();
  TextColumn get accountRole => text().nullable()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  BoolColumn get includeNetWorth => boolean().withDefault(const Constant(true))();
  BoolColumn get objectHasCurrencySetting => boolean().withDefault(const Constant(true))();

  TextColumn get currencyId => text().nullable()();
  TextColumn get currencyCode => text()();
  TextColumn get currencyName => text().withDefault(const Constant(''))();
  TextColumn get currencySymbol => text()();
  IntColumn get currencyDecimalPlaces => integer().withDefault(const Constant(2))();

  TextColumn get primaryCurrencyId => text().nullable()();
  TextColumn get primaryCurrencyCode => text().nullable()();
  TextColumn get primaryCurrencySymbol => text().nullable()();
  IntColumn get primaryCurrencyDecimalPlaces => integer().nullable()();

  IntColumn get currentBalanceMinor => integer().withDefault(const Constant(0))();
  IntColumn get pcCurrentBalanceMinor => integer().nullable()();
  IntColumn get openingBalanceMinor => integer().withDefault(const Constant(0))();
  IntColumn get virtualBalanceMinor => integer().withDefault(const Constant(0))();

  TextColumn get creditCardType => text().nullable()();
  TextColumn get liabilityType => text().nullable()();
  TextColumn get liabilityDirection => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get lastActivity => text().nullable()();
  TextColumn get updatedAt => text().nullable()();
  DateTimeColumn get syncedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class AccountMeta extends Table {
  TextColumn get accountId => text().references(Accounts, #id, onDelete: KeyAction.cascade)();
  TextColumn get localRole => text().withDefault(const Constant('none'))();
  IntColumn get reserveMinor => integer().withDefault(const Constant(0))();
  IntColumn get displayOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {accountId};
}

class Categories extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get color => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get objectHasCurrencySetting => boolean().withDefault(const Constant(false))();
  TextColumn get primaryCurrencyCode => text().nullable()();
  TextColumn get primaryCurrencySymbol => text().nullable()();
  IntColumn get primaryCurrencyDecimalPlaces => integer().nullable()();
  TextColumn get updatedAt => text().nullable()();
  DateTimeColumn get syncedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Budgets extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  IntColumn get order => integer().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();
  TextColumn get autoBudgetType => text().nullable()();
  TextColumn get autoBudgetPeriod => text().nullable()();
  TextColumn get updatedAt => text().nullable()();
  DateTimeColumn get syncedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class BudgetLimits extends Table {
  TextColumn get id => text()();
  TextColumn get budgetId => text()();
  DateTimeColumn get start => dateTime()();
  DateTimeColumn get end => dateTime()();
  TextColumn get currencyCode => text()();
  TextColumn get currencySymbol => text()();
  IntColumn get currencyDecimalPlaces => integer().withDefault(const Constant(2))();
  IntColumn get amountMinor => integer()();
  IntColumn get pcAmountMinor => integer().nullable()();
  TextColumn get primaryCurrencyCode => text().nullable()();
  TextColumn get primaryCurrencySymbol => text().nullable()();
  IntColumn get primaryCurrencyDecimalPlaces => integer().nullable()();
  TextColumn get period => text().nullable()();
  TextColumn get updatedAt => text().nullable()();
  DateTimeColumn get syncedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Transactions extends Table {
  TextColumn get localId => text()();
  TextColumn get externalId => text().nullable()();
  TextColumn get remoteId => text().nullable()();
  TextColumn get transactionJournalId => text().nullable()();

  TextColumn get type => text()();
  DateTimeColumn get date => dateTime()();

  IntColumn get amountMinor => integer()();
  IntColumn get pcAmountMinor => integer().nullable()();
  IntColumn get foreignAmountMinor => integer().nullable()();

  TextColumn get currencyId => text().nullable()();
  TextColumn get currencyCode => text()();
  TextColumn get currencySymbol => text()();
  IntColumn get currencyDecimalPlaces => integer().withDefault(const Constant(2))();

  TextColumn get foreignCurrencyCode => text().nullable()();
  TextColumn get foreignCurrencySymbol => text().nullable()();
  IntColumn get foreignCurrencyDecimalPlaces => integer().nullable()();

  TextColumn get primaryCurrencyId => text().nullable()();
  TextColumn get primaryCurrencyCode => text().nullable()();
  TextColumn get primaryCurrencySymbol => text().nullable()();
  IntColumn get primaryCurrencyDecimalPlaces => integer().nullable()();

  TextColumn get sourceId => text().nullable()();
  TextColumn get sourceName => text().nullable()();
  TextColumn get sourceType => text().nullable()();

  TextColumn get destinationId => text().nullable()();
  TextColumn get destinationName => text().nullable()();
  TextColumn get destinationType => text().nullable()();

  TextColumn get categoryId => text().nullable()();
  TextColumn get categoryName => text().nullable()();

  TextColumn get budgetId => text().nullable()();
  TextColumn get budgetName => text().nullable()();

  TextColumn get piggyBankId => text().nullable()();
  TextColumn get piggyBankName => text().nullable()();

  TextColumn get description => text()();
  TextColumn get notes => text().nullable()();
  TextColumn get tagsJson => text().nullable()();
  BoolColumn get reconciled => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  IntColumn get splitCount => integer().withDefault(const Constant(1))();

  TextColumn get syncState => text().withDefault(const Constant('synced'))();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {localId};
}

class SyncQueue extends Table {
  TextColumn get id => text()();
  TextColumn get entityType => text()();
  TextColumn get entityLocalId => text()();
  TextColumn get operation => text()();
  TextColumn get payloadJson => text()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  IntColumn get lastStatusCode => integer().nullable()();
  TextColumn get externalId => text().nullable()();
  TextColumn get remoteId => text().nullable()();
  TextColumn get transactionJournalId => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get nextRetryAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class AppSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

class Bills extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  TextColumn get currencyCode => text()();
  TextColumn get currencySymbol => text()();
  IntColumn get currencyDecimalPlaces => integer().withDefault(const Constant(2))();
  IntColumn get amountMinMinor => integer().withDefault(const Constant(0))();
  IntColumn get amountMaxMinor => integer().withDefault(const Constant(0))();
  IntColumn get amountAvgMinor => integer().withDefault(const Constant(0))();
  TextColumn get repeatFreq => text().withDefault(const Constant('monthly'))();
  DateTimeColumn get nextExpectedMatch => dateTime().nullable()();
  TextColumn get paidDatesJson => text().nullable()();
  TextColumn get payDatesJson => text().nullable()();
  IntColumn get order => integer().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();
  TextColumn get updatedAt => text().nullable()();
  DateTimeColumn get syncedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class PiggyBanks extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get accountId => text().nullable()();
  TextColumn get accountName => text().nullable()();
  TextColumn get currencyCode => text()();
  TextColumn get currencySymbol => text()();
  IntColumn get currencyDecimalPlaces => integer().withDefault(const Constant(2))();
  IntColumn get targetAmountMinor => integer().withDefault(const Constant(0))();
  IntColumn get currentAmountMinor => integer().withDefault(const Constant(0))();
  IntColumn get leftToSaveMinor => integer().withDefault(const Constant(0))();
  IntColumn get percentage => integer().nullable()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  IntColumn get order => integer().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();
  TextColumn get updatedAt => text().nullable()();
  DateTimeColumn get syncedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Tags extends Table {
  TextColumn get id => text()();
  TextColumn get tag => text()();
  TextColumn get description => text().nullable()();
  TextColumn get date => text().nullable()();
  TextColumn get updatedAt => text().nullable()();
  DateTimeColumn get syncedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class JournalLinks extends Table {
  TextColumn get id => text()();
  TextColumn get linkTypeId => text().nullable()();
  TextColumn get linkTypeName => text()();
  TextColumn get inwardLabel => text().nullable()();
  TextColumn get outwardLabel => text().nullable()();
  TextColumn get inwardId => text()();
  TextColumn get outwardId => text()();
  TextColumn get notes => text().nullable()();
  TextColumn get updatedAt => text().nullable()();
  DateTimeColumn get syncedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Attachments extends Table {
  TextColumn get localId => text()();
  TextColumn get remoteId => text().nullable()();
  TextColumn get attachableType =>
      text().withDefault(const Constant('TransactionJournal'))();
  TextColumn get attachableId => text()();
  TextColumn get filename => text()();
  TextColumn get title => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get mime => text().nullable()();
  IntColumn get size => integer().nullable()();
  TextColumn get downloadUrl => text().nullable()();
  TextColumn get localPath => text().nullable()();
  TextColumn get syncState => text().withDefault(const Constant('synced'))();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {localId};
}
