import 'dart:convert';

import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:csv/csv.dart';
import 'package:drift/drift.dart';

class BackupSnapshotCodec {
  const BackupSnapshotCodec._();

  static const List<String> csvHeaders = <String>[
    'type',
    'date',
    'amount',
    'currency_code',
    'source_name',
    'destination_name',
    'category_name',
    'description',
    'notes',
    'external_id',
    'tags',
  ];

  static const List<String> requiredSnapshotKeys = <String>[
    'currencies',
    'accounts',
    'account_meta',
    'categories',
    'transactions',
    'sync_queue',
    'app_settings',
  ];

  static String buildTransactionsCsv(List<Transaction> transactions) {
    final rows = <List<dynamic>>[
      csvHeaders,
      for (final tx in transactions)
        if (!tx.isDeleted)
          <dynamic>[
            tx.type,
            tx.date.toUtc().toIso8601String(),
            MoneyUtils.toApiDecimalString(
              tx.amountMinor,
              decimalPlaces: tx.currencyDecimalPlaces,
            ),
            tx.currencyCode,
            tx.sourceName ?? '',
            tx.destinationName ?? '',
            tx.categoryName ?? '',
            tx.description,
            tx.notes ?? '',
            tx.externalId ?? '',
            _formatTags(tx.tagsJson),
          ],
    ];

    return Csv().encode(rows);
  }

  static Map<String, dynamic> encodeSnapshotPayload({
    required DateTime exportedAt,
    required List<Currency> currencies,
    required List<Account> accounts,
    required List<AccountMetaData> accountMeta,
    required List<Category> categories,
    List<Budget> budgets = const <Budget>[],
    List<BudgetLimit> budgetLimits = const <BudgetLimit>[],
    List<Bill> bills = const <Bill>[],
    List<PiggyBank> piggyBanks = const <PiggyBank>[],
    List<Tag> tags = const <Tag>[],
    required List<Transaction> transactions,
    required List<SyncQueueData> syncQueue,
    required List<AppSetting> appSettings,
  }) {
    return <String, dynamic>{
      'format_version': AppConstants.backupFormatVersion,
      'exported_at': exportedAt.toUtc().toIso8601String(),
      'currencies': currencies.map(_currencyToJson).toList(),
      'accounts': accounts.map(_accountToJson).toList(),
      'account_meta': accountMeta.map(_accountMetaToJson).toList(),
      'categories': categories.map(_categoryToJson).toList(),
      'budgets': budgets.map(_budgetToJson).toList(),
      'budget_limits': budgetLimits.map(_budgetLimitToJson).toList(),
      'bills': bills.map(_billToJson).toList(),
      'piggy_banks': piggyBanks.map(_piggyBankToJson).toList(),
      'tags': tags.map(_tagToJson).toList(),
      'transactions': transactions.map(_transactionToJson).toList(),
      'sync_queue': syncQueue.map(_syncQueueToJson).toList(),
      'app_settings': appSettings.map(_appSettingToJson).toList(),
    };
  }

  static ParsedBackupSnapshot validateAndParseSnapshot(String rawJson) {
    final trimmed = rawJson.trim();
    if (trimmed.isEmpty) {
      throw const FormatException('Snapshot JSON is empty.');
    }

    final Object? decoded;
    try {
      decoded = jsonDecode(trimmed);
    } on FormatException catch (e) {
      throw FormatException('Invalid JSON syntax: ${e.message}');
    }

    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Snapshot root must be a JSON object.');
    }

    final version = decoded['format_version'];
    if (version?.toString() != AppConstants.backupFormatVersion) {
      throw FormatException(
        'Unsupported snapshot format_version: ${version ?? 'missing'} '
        '(expected ${AppConstants.backupFormatVersion}).',
      );
    }

    for (final key in requiredSnapshotKeys) {
      if (!decoded.containsKey(key) || decoded[key] is! List<dynamic>) {
        throw FormatException('Missing or invalid list key: "$key".');
      }
    }

    final rawBudgets = decoded['budgets'];
    if (rawBudgets != null && rawBudgets is! List<dynamic>) {
      throw const FormatException('Invalid list key: "budgets".');
    }
    final rawBudgetLimits = decoded['budget_limits'];
    if (rawBudgetLimits != null && rawBudgetLimits is! List<dynamic>) {
      throw const FormatException('Invalid list key: "budget_limits".');
    }
    final rawBills = decoded['bills'];
    if (rawBills != null && rawBills is! List<dynamic>) {
      throw const FormatException('Invalid list key: "bills".');
    }
    final rawPiggyBanks = decoded['piggy_banks'];
    if (rawPiggyBanks != null && rawPiggyBanks is! List<dynamic>) {
      throw const FormatException('Invalid list key: "piggy_banks".');
    }
    final rawTags = decoded['tags'];
    if (rawTags != null && rawTags is! List<dynamic>) {
      throw const FormatException('Invalid list key: "tags".');
    }

    return ParsedBackupSnapshot(
      currencies: _parseList(decoded['currencies'] as List<dynamic>, 'currencies', _currencyFromJson),
      accounts: _parseList(decoded['accounts'] as List<dynamic>, 'accounts', _accountFromJson),
      accountMeta: _parseList(decoded['account_meta'] as List<dynamic>, 'account_meta', _accountMetaFromJson),
      categories: _parseList(decoded['categories'] as List<dynamic>, 'categories', _categoryFromJson),
      budgets: rawBudgets == null
          ? const <BudgetsCompanion>[]
          : _parseList(rawBudgets as List<dynamic>, 'budgets', _budgetFromJson),
      budgetLimits: rawBudgetLimits == null
          ? const <BudgetLimitsCompanion>[]
          : _parseList(rawBudgetLimits as List<dynamic>, 'budget_limits', _budgetLimitFromJson),
      bills: rawBills == null
          ? const <BillsCompanion>[]
          : _parseList(rawBills as List<dynamic>, 'bills', _billFromJson),
      piggyBanks: rawPiggyBanks == null
          ? const <PiggyBanksCompanion>[]
          : _parseList(rawPiggyBanks as List<dynamic>, 'piggy_banks', _piggyBankFromJson),
      tags: rawTags == null
          ? const <TagsCompanion>[]
          : _parseList(rawTags as List<dynamic>, 'tags', _tagFromJson),
      transactions: _parseList(decoded['transactions'] as List<dynamic>, 'transactions', _transactionFromJson),
      syncQueue: _parseList(decoded['sync_queue'] as List<dynamic>, 'sync_queue', _syncQueueFromJson),
      appSettings: _parseList(decoded['app_settings'] as List<dynamic>, 'app_settings', _appSettingFromJson),
    );
  }

  static List<T> _parseList<T>(
    List<dynamic> rawList,
    String key,
    T Function(Map<String, dynamic> map) parser,
  ) {
    final result = <T>[];
    for (var i = 0; i < rawList.length; i++) {
      final item = rawList[i];
      if (item is! Map<String, dynamic>) {
        throw FormatException('Entry $i in "$key" must be a JSON object.');
      }
      result.add(parser(item));
    }
    return result;
  }

  static String _formatTags(String? tagsJson) {
    if (tagsJson == null || tagsJson.trim().isEmpty) return '';
    try {
      final decoded = jsonDecode(tagsJson);
      if (decoded is List<dynamic>) {
        return decoded.map((e) => e.toString()).join(', ');
      }
    } on FormatException {
      return tagsJson;
    }
    return tagsJson;
  }

  static Map<String, dynamic> _currencyToJson(Currency c) => <String, dynamic>{
        'id': c.id,
        'code': c.code,
        'name': c.name,
        'symbol': c.symbol,
        'decimal_places': c.decimalPlaces,
        'enabled': c.enabled,
        'is_primary': c.isPrimary,
        'updated_at': c.updatedAt,
      };

  static CurrenciesCompanion _currencyFromJson(Map<String, dynamic> m) =>
      CurrenciesCompanion.insert(
        id: _reqString(m, 'id'),
        code: _reqString(m, 'code'),
        name: _reqString(m, 'name'),
        symbol: _reqString(m, 'symbol'),
        decimalPlaces: Value(
          _optInt(m, 'decimal_places') ?? AppConstants.defaultDecimalPlaces,
        ),
        enabled: Value(_optBool(m, 'enabled') ?? true),
        isPrimary: Value(_optBool(m, 'is_primary') ?? false),
        updatedAt: Value(_optString(m, 'updated_at')),
      );

  static Map<String, dynamic> _accountToJson(Account a) => <String, dynamic>{
        'id': a.id,
        'name': a.name,
        'type': a.type,
        'account_role': a.accountRole,
        'active': a.active,
        'include_net_worth': a.includeNetWorth,
        'object_has_currency_setting': a.objectHasCurrencySetting,
        'currency_id': a.currencyId,
        'currency_code': a.currencyCode,
        'currency_name': a.currencyName,
        'currency_symbol': a.currencySymbol,
        'currency_decimal_places': a.currencyDecimalPlaces,
        'primary_currency_id': a.primaryCurrencyId,
        'primary_currency_code': a.primaryCurrencyCode,
        'primary_currency_symbol': a.primaryCurrencySymbol,
        'primary_currency_decimal_places': a.primaryCurrencyDecimalPlaces,
        'current_balance_minor': a.currentBalanceMinor,
        'pc_current_balance_minor': a.pcCurrentBalanceMinor,
        'opening_balance_minor': a.openingBalanceMinor,
        'virtual_balance_minor': a.virtualBalanceMinor,
        'credit_card_type': a.creditCardType,
        'liability_type': a.liabilityType,
        'liability_direction': a.liabilityDirection,
        'notes': a.notes,
        'last_activity': a.lastActivity,
        'updated_at': a.updatedAt,
        'synced_at': a.syncedAt?.toUtc().toIso8601String(),
      };

  static AccountsCompanion _accountFromJson(Map<String, dynamic> m) =>
      AccountsCompanion.insert(
        id: _reqString(m, 'id'),
        name: _reqString(m, 'name'),
        type: _reqString(m, 'type'),
        accountRole: Value(_optString(m, 'account_role')),
        active: Value(_optBool(m, 'active') ?? true),
        includeNetWorth: Value(_optBool(m, 'include_net_worth') ?? true),
        objectHasCurrencySetting:
            Value(_optBool(m, 'object_has_currency_setting') ?? true),
        currencyId: Value(_optString(m, 'currency_id')),
        currencyCode: _reqString(m, 'currency_code'),
        currencyName: Value(_optString(m, 'currency_name') ?? ''),
        currencySymbol: _reqString(m, 'currency_symbol'),
        currencyDecimalPlaces: Value(
          _optInt(m, 'currency_decimal_places') ??
              AppConstants.defaultDecimalPlaces,
        ),
        primaryCurrencyId: Value(_optString(m, 'primary_currency_id')),
        primaryCurrencyCode: Value(_optString(m, 'primary_currency_code')),
        primaryCurrencySymbol: Value(_optString(m, 'primary_currency_symbol')),
        primaryCurrencyDecimalPlaces:
            Value(_optInt(m, 'primary_currency_decimal_places')),
        currentBalanceMinor: Value(_optInt(m, 'current_balance_minor') ?? 0),
        pcCurrentBalanceMinor: Value(_optInt(m, 'pc_current_balance_minor')),
        openingBalanceMinor: Value(_optInt(m, 'opening_balance_minor') ?? 0),
        virtualBalanceMinor: Value(_optInt(m, 'virtual_balance_minor') ?? 0),
        creditCardType: Value(_optString(m, 'credit_card_type')),
        liabilityType: Value(_optString(m, 'liability_type')),
        liabilityDirection: Value(_optString(m, 'liability_direction')),
        notes: Value(_optString(m, 'notes')),
        lastActivity: Value(_optString(m, 'last_activity')),
        updatedAt: Value(_optString(m, 'updated_at')),
        syncedAt: Value(_optDateTime(m, 'synced_at')),
      );

  static Map<String, dynamic> _accountMetaToJson(AccountMetaData m) =>
      <String, dynamic>{
        'account_id': m.accountId,
        'local_role': m.localRole,
        'reserve_minor': m.reserveMinor,
        'display_order': m.displayOrder,
        'updated_at': m.updatedAt.toUtc().toIso8601String(),
      };

  static AccountMetaCompanion _accountMetaFromJson(Map<String, dynamic> m) =>
      AccountMetaCompanion.insert(
        accountId: _reqString(m, 'account_id'),
        localRole: Value(_optString(m, 'local_role') ?? 'none'),
        reserveMinor: Value(_optInt(m, 'reserve_minor') ?? 0),
        displayOrder: Value(_optInt(m, 'display_order') ?? 0),
        updatedAt: _reqDateTime(m, 'updated_at'),
      );

  static Map<String, dynamic> _categoryToJson(Category c) => <String, dynamic>{
        'id': c.id,
        'name': c.name,
        'color': c.color,
        'notes': c.notes,
        'object_has_currency_setting': c.objectHasCurrencySetting,
        'primary_currency_code': c.primaryCurrencyCode,
        'primary_currency_symbol': c.primaryCurrencySymbol,
        'primary_currency_decimal_places': c.primaryCurrencyDecimalPlaces,
        'updated_at': c.updatedAt,
        'synced_at': c.syncedAt?.toUtc().toIso8601String(),
      };

  static CategoriesCompanion _categoryFromJson(Map<String, dynamic> m) =>
      CategoriesCompanion.insert(
        id: _reqString(m, 'id'),
        name: _reqString(m, 'name'),
        color: Value(_optString(m, 'color')),
        notes: Value(_optString(m, 'notes')),
        objectHasCurrencySetting:
            Value(_optBool(m, 'object_has_currency_setting') ?? false),
        primaryCurrencyCode: Value(_optString(m, 'primary_currency_code')),
        primaryCurrencySymbol: Value(_optString(m, 'primary_currency_symbol')),
        primaryCurrencyDecimalPlaces:
            Value(_optInt(m, 'primary_currency_decimal_places')),
        updatedAt: Value(_optString(m, 'updated_at')),
        syncedAt: Value(_optDateTime(m, 'synced_at')),
      );

  static Map<String, dynamic> _budgetToJson(Budget b) => <String, dynamic>{
        'id': b.id,
        'name': b.name,
        'active': b.active,
        'order': b.order,
        'notes': b.notes,
        'auto_budget_type': b.autoBudgetType,
        'auto_budget_period': b.autoBudgetPeriod,
        'updated_at': b.updatedAt,
        'synced_at': b.syncedAt?.toUtc().toIso8601String(),
      };

  static BudgetsCompanion _budgetFromJson(Map<String, dynamic> m) =>
      BudgetsCompanion.insert(
        id: _reqString(m, 'id'),
        name: _reqString(m, 'name'),
        active: Value(_optBool(m, 'active') ?? true),
        order: Value(_optInt(m, 'order') ?? 0),
        notes: Value(_optString(m, 'notes')),
        autoBudgetType: Value(_optString(m, 'auto_budget_type')),
        autoBudgetPeriod: Value(_optString(m, 'auto_budget_period')),
        updatedAt: Value(_optString(m, 'updated_at')),
        syncedAt: Value(_optDateTime(m, 'synced_at')),
      );

  static Map<String, dynamic> _budgetLimitToJson(BudgetLimit bl) =>
      <String, dynamic>{
        'id': bl.id,
        'budget_id': bl.budgetId,
        'start': bl.start.toUtc().toIso8601String(),
        'end': bl.end.toUtc().toIso8601String(),
        'currency_code': bl.currencyCode,
        'currency_symbol': bl.currencySymbol,
        'currency_decimal_places': bl.currencyDecimalPlaces,
        'amount_minor': bl.amountMinor,
        'pc_amount_minor': bl.pcAmountMinor,
        'primary_currency_code': bl.primaryCurrencyCode,
        'primary_currency_symbol': bl.primaryCurrencySymbol,
        'primary_currency_decimal_places': bl.primaryCurrencyDecimalPlaces,
        'period': bl.period,
        'updated_at': bl.updatedAt,
        'synced_at': bl.syncedAt?.toUtc().toIso8601String(),
      };

  static BudgetLimitsCompanion _budgetLimitFromJson(Map<String, dynamic> m) =>
      BudgetLimitsCompanion.insert(
        id: _reqString(m, 'id'),
        budgetId: _reqString(m, 'budget_id'),
        start: _reqDateTime(m, 'start'),
        end: _reqDateTime(m, 'end'),
        currencyCode: _reqString(m, 'currency_code'),
        currencySymbol: _reqString(m, 'currency_symbol'),
        currencyDecimalPlaces: Value(
          _optInt(m, 'currency_decimal_places') ??
              AppConstants.defaultDecimalPlaces,
        ),
        amountMinor: _reqInt(m, 'amount_minor'),
        pcAmountMinor: Value(_optInt(m, 'pc_amount_minor')),
        primaryCurrencyCode: Value(_optString(m, 'primary_currency_code')),
        primaryCurrencySymbol: Value(_optString(m, 'primary_currency_symbol')),
        primaryCurrencyDecimalPlaces:
            Value(_optInt(m, 'primary_currency_decimal_places')),
        period: Value(_optString(m, 'period')),
        updatedAt: Value(_optString(m, 'updated_at')),
        syncedAt: Value(_optDateTime(m, 'synced_at')),
      );

  static Map<String, dynamic> _billToJson(Bill b) => <String, dynamic>{
        'id': b.id,
        'name': b.name,
        'active': b.active,
        'currency_code': b.currencyCode,
        'currency_symbol': b.currencySymbol,
        'currency_decimal_places': b.currencyDecimalPlaces,
        'amount_min_minor': b.amountMinMinor,
        'amount_max_minor': b.amountMaxMinor,
        'amount_avg_minor': b.amountAvgMinor,
        'repeat_freq': b.repeatFreq,
        'next_expected_match': b.nextExpectedMatch?.toUtc().toIso8601String(),
        'paid_dates_json': b.paidDatesJson,
        'pay_dates_json': b.payDatesJson,
        'order': b.order,
        'notes': b.notes,
        'updated_at': b.updatedAt,
        'synced_at': b.syncedAt?.toUtc().toIso8601String(),
      };

  static BillsCompanion _billFromJson(Map<String, dynamic> m) =>
      BillsCompanion.insert(
        id: _reqString(m, 'id'),
        name: _reqString(m, 'name'),
        active: Value(_optBool(m, 'active') ?? true),
        currencyCode: _reqString(m, 'currency_code'),
        currencySymbol: _reqString(m, 'currency_symbol'),
        currencyDecimalPlaces: Value(
          _optInt(m, 'currency_decimal_places') ??
              AppConstants.defaultDecimalPlaces,
        ),
        amountMinMinor: Value(_optInt(m, 'amount_min_minor') ?? 0),
        amountMaxMinor: Value(_optInt(m, 'amount_max_minor') ?? 0),
        amountAvgMinor: Value(_optInt(m, 'amount_avg_minor') ?? 0),
        repeatFreq: Value(_optString(m, 'repeat_freq') ?? 'monthly'),
        nextExpectedMatch: Value(_optDateTime(m, 'next_expected_match')),
        paidDatesJson: Value(_optString(m, 'paid_dates_json')),
        payDatesJson: Value(_optString(m, 'pay_dates_json')),
        order: Value(_optInt(m, 'order') ?? 0),
        notes: Value(_optString(m, 'notes')),
        updatedAt: Value(_optString(m, 'updated_at')),
        syncedAt: Value(_optDateTime(m, 'synced_at')),
      );

  static Map<String, dynamic> _piggyBankToJson(PiggyBank p) =>
      <String, dynamic>{
        'id': p.id,
        'name': p.name,
        'account_id': p.accountId,
        'account_name': p.accountName,
        'currency_code': p.currencyCode,
        'currency_symbol': p.currencySymbol,
        'currency_decimal_places': p.currencyDecimalPlaces,
        'target_amount_minor': p.targetAmountMinor,
        'current_amount_minor': p.currentAmountMinor,
        'left_to_save_minor': p.leftToSaveMinor,
        'percentage': p.percentage,
        'active': p.active,
        'order': p.order,
        'notes': p.notes,
        'updated_at': p.updatedAt,
        'synced_at': p.syncedAt?.toUtc().toIso8601String(),
      };

  static PiggyBanksCompanion _piggyBankFromJson(Map<String, dynamic> m) =>
      PiggyBanksCompanion.insert(
        id: _reqString(m, 'id'),
        name: _reqString(m, 'name'),
        accountId: Value(_optString(m, 'account_id')),
        accountName: Value(_optString(m, 'account_name')),
        currencyCode: _reqString(m, 'currency_code'),
        currencySymbol: _reqString(m, 'currency_symbol'),
        currencyDecimalPlaces: Value(
          _optInt(m, 'currency_decimal_places') ??
              AppConstants.defaultDecimalPlaces,
        ),
        targetAmountMinor: Value(_optInt(m, 'target_amount_minor') ?? 0),
        currentAmountMinor: Value(_optInt(m, 'current_amount_minor') ?? 0),
        leftToSaveMinor: Value(_optInt(m, 'left_to_save_minor') ?? 0),
        percentage: Value(_optInt(m, 'percentage')),
        active: Value(_optBool(m, 'active') ?? true),
        order: Value(_optInt(m, 'order') ?? 0),
        notes: Value(_optString(m, 'notes')),
        updatedAt: Value(_optString(m, 'updated_at')),
        syncedAt: Value(_optDateTime(m, 'synced_at')),
      );

  static Map<String, dynamic> _tagToJson(Tag t) => <String, dynamic>{
        'id': t.id,
        'tag': t.tag,
        'description': t.description,
        'date': t.date,
        'updated_at': t.updatedAt,
        'synced_at': t.syncedAt?.toUtc().toIso8601String(),
      };

  static TagsCompanion _tagFromJson(Map<String, dynamic> m) =>
      TagsCompanion.insert(
        id: _reqString(m, 'id'),
        tag: _reqString(m, 'tag'),
        description: Value(_optString(m, 'description')),
        date: Value(_optString(m, 'date')),
        updatedAt: Value(_optString(m, 'updated_at')),
        syncedAt: Value(_optDateTime(m, 'synced_at')),
      );

  static Map<String, dynamic> _transactionToJson(Transaction t) =>
      <String, dynamic>{
        'local_id': t.localId,
        'external_id': t.externalId,
        'remote_id': t.remoteId,
        'transaction_journal_id': t.transactionJournalId,
        'type': t.type,
        'date': t.date.toUtc().toIso8601String(),
        'amount_minor': t.amountMinor,
        'pc_amount_minor': t.pcAmountMinor,
        'foreign_amount_minor': t.foreignAmountMinor,
        'currency_id': t.currencyId,
        'currency_code': t.currencyCode,
        'currency_symbol': t.currencySymbol,
        'currency_decimal_places': t.currencyDecimalPlaces,
        'foreign_currency_code': t.foreignCurrencyCode,
        'foreign_currency_symbol': t.foreignCurrencySymbol,
        'foreign_currency_decimal_places': t.foreignCurrencyDecimalPlaces,
        'primary_currency_id': t.primaryCurrencyId,
        'primary_currency_code': t.primaryCurrencyCode,
        'primary_currency_symbol': t.primaryCurrencySymbol,
        'primary_currency_decimal_places': t.primaryCurrencyDecimalPlaces,
        'source_id': t.sourceId,
        'source_name': t.sourceName,
        'source_type': t.sourceType,
        'destination_id': t.destinationId,
        'destination_name': t.destinationName,
        'destination_type': t.destinationType,
        'category_id': t.categoryId,
        'category_name': t.categoryName,
        'budget_id': t.budgetId,
        'budget_name': t.budgetName,
        'description': t.description,
        'notes': t.notes,
        'tags_json': t.tagsJson,
        'reconciled': t.reconciled,
        'is_deleted': t.isDeleted,
        'sync_state': t.syncState,
        'last_error': t.lastError,
        'created_at': t.createdAt.toUtc().toIso8601String(),
        'updated_at': t.updatedAt.toUtc().toIso8601String(),
      };

  static TransactionsCompanion _transactionFromJson(Map<String, dynamic> m) =>
      TransactionsCompanion.insert(
        localId: _reqString(m, 'local_id'),
        externalId: Value(_optString(m, 'external_id')),
        remoteId: Value(_optString(m, 'remote_id')),
        transactionJournalId: Value(_optString(m, 'transaction_journal_id')),
        type: _reqString(m, 'type'),
        date: _reqDateTime(m, 'date'),
        amountMinor: _reqInt(m, 'amount_minor'),
        pcAmountMinor: Value(_optInt(m, 'pc_amount_minor')),
        foreignAmountMinor: Value(_optInt(m, 'foreign_amount_minor')),
        currencyId: Value(_optString(m, 'currency_id')),
        currencyCode: _reqString(m, 'currency_code'),
        currencySymbol: _reqString(m, 'currency_symbol'),
        currencyDecimalPlaces: Value(
          _optInt(m, 'currency_decimal_places') ??
              AppConstants.defaultDecimalPlaces,
        ),
        foreignCurrencyCode: Value(_optString(m, 'foreign_currency_code')),
        foreignCurrencySymbol: Value(_optString(m, 'foreign_currency_symbol')),
        foreignCurrencyDecimalPlaces:
            Value(_optInt(m, 'foreign_currency_decimal_places')),
        primaryCurrencyId: Value(_optString(m, 'primary_currency_id')),
        primaryCurrencyCode: Value(_optString(m, 'primary_currency_code')),
        primaryCurrencySymbol: Value(_optString(m, 'primary_currency_symbol')),
        primaryCurrencyDecimalPlaces:
            Value(_optInt(m, 'primary_currency_decimal_places')),
        sourceId: Value(_optString(m, 'source_id')),
        sourceName: Value(_optString(m, 'source_name')),
        sourceType: Value(_optString(m, 'source_type')),
        destinationId: Value(_optString(m, 'destination_id')),
        destinationName: Value(_optString(m, 'destination_name')),
        destinationType: Value(_optString(m, 'destination_type')),
        categoryId: Value(_optString(m, 'category_id')),
        categoryName: Value(_optString(m, 'category_name')),
        budgetId: Value(_optString(m, 'budget_id')),
        budgetName: Value(_optString(m, 'budget_name')),
        description: _reqString(m, 'description'),
        notes: Value(_optString(m, 'notes')),
        tagsJson: Value(_optString(m, 'tags_json')),
        reconciled: Value(_optBool(m, 'reconciled') ?? false),
        isDeleted: Value(_optBool(m, 'is_deleted') ?? false),
        syncState: Value(_optString(m, 'sync_state') ?? 'synced'),
        lastError: Value(_optString(m, 'last_error')),
        createdAt: _reqDateTime(m, 'created_at'),
        updatedAt: _reqDateTime(m, 'updated_at'),
      );

  static Map<String, dynamic> _syncQueueToJson(SyncQueueData sq) =>
      <String, dynamic>{
        'id': sq.id,
        'entity_type': sq.entityType,
        'entity_local_id': sq.entityLocalId,
        'operation': sq.operation,
        'payload_json': sq.payloadJson,
        'status': sq.status,
        'attempts': sq.attempts,
        'last_error': sq.lastError,
        'last_status_code': sq.lastStatusCode,
        'external_id': sq.externalId,
        'remote_id': sq.remoteId,
        'transaction_journal_id': sq.transactionJournalId,
        'created_at': sq.createdAt.toUtc().toIso8601String(),
        'updated_at': sq.updatedAt.toUtc().toIso8601String(),
        'next_retry_at': sq.nextRetryAt?.toUtc().toIso8601String(),
      };

  static SyncQueueCompanion _syncQueueFromJson(Map<String, dynamic> m) =>
      SyncQueueCompanion.insert(
        id: _reqString(m, 'id'),
        entityType: _reqString(m, 'entity_type'),
        entityLocalId: _reqString(m, 'entity_local_id'),
        operation: _reqString(m, 'operation'),
        payloadJson: _reqString(m, 'payload_json'),
        status: Value(_optString(m, 'status') ?? 'pending'),
        attempts: Value(_optInt(m, 'attempts') ?? 0),
        lastError: Value(_optString(m, 'last_error')),
        lastStatusCode: Value(_optInt(m, 'last_status_code')),
        externalId: Value(_optString(m, 'external_id')),
        remoteId: Value(_optString(m, 'remote_id')),
        transactionJournalId: Value(_optString(m, 'transaction_journal_id')),
        createdAt: _reqDateTime(m, 'created_at'),
        updatedAt: _reqDateTime(m, 'updated_at'),
        nextRetryAt: Value(_optDateTime(m, 'next_retry_at')),
      );

  static Map<String, dynamic> _appSettingToJson(AppSetting s) =>
      <String, dynamic>{
        'key': s.key,
        'value': s.value,
        'updated_at': s.updatedAt.toUtc().toIso8601String(),
      };

  static AppSettingsCompanion _appSettingFromJson(Map<String, dynamic> m) =>
      AppSettingsCompanion.insert(
        key: _reqString(m, 'key'),
        value: _reqString(m, 'value'),
        updatedAt: _reqDateTime(m, 'updated_at'),
      );

  static String _reqString(Map<String, dynamic> m, String key) {
    final v = m[key];
    if (v is! String) throw FormatException('Expected string for "$key".');
    return v;
  }

  static String? _optString(Map<String, dynamic> m, String key) {
    final v = m[key];
    if (v == null) return null;
    if (v is! String) throw FormatException('Expected string or null for "$key".');
    return v;
  }

  static int _reqInt(Map<String, dynamic> m, String key) {
    final v = m[key];
    if (v is! int) throw FormatException('Expected integer for "$key".');
    return v;
  }

  static int? _optInt(Map<String, dynamic> m, String key) {
    final v = m[key];
    if (v == null) return null;
    if (v is! int) throw FormatException('Expected integer or null for "$key".');
    return v;
  }

  static bool? _optBool(Map<String, dynamic> m, String key) {
    final v = m[key];
    if (v == null) return null;
    if (v is! bool) throw FormatException('Expected boolean or null for "$key".');
    return v;
  }

  static DateTime _reqDateTime(Map<String, dynamic> m, String key) =>
      DateTime.tryParse(_reqString(m, key)) ??
      (throw FormatException('Invalid ISO-8601 timestamp for "$key".'));

  static DateTime? _optDateTime(Map<String, dynamic> m, String key) {
    final raw = _optString(m, key);
    if (raw == null) return null;
    return DateTime.tryParse(raw) ??
        (throw FormatException('Invalid ISO-8601 timestamp for "$key".'));
  }
}

class ParsedBackupSnapshot {
  const ParsedBackupSnapshot({
    required this.currencies,
    required this.accounts,
    required this.accountMeta,
    required this.categories,
    this.budgets = const <BudgetsCompanion>[],
    this.budgetLimits = const <BudgetLimitsCompanion>[],
    this.bills = const <BillsCompanion>[],
    this.piggyBanks = const <PiggyBanksCompanion>[],
    this.tags = const <TagsCompanion>[],
    required this.transactions,
    required this.syncQueue,
    required this.appSettings,
  });

  final List<CurrenciesCompanion> currencies;
  final List<AccountsCompanion> accounts;
  final List<AccountMetaCompanion> accountMeta;
  final List<CategoriesCompanion> categories;
  final List<BudgetsCompanion> budgets;
  final List<BudgetLimitsCompanion> budgetLimits;
  final List<BillsCompanion> bills;
  final List<PiggyBanksCompanion> piggyBanks;
  final List<TagsCompanion> tags;
  final List<TransactionsCompanion> transactions;
  final List<SyncQueueCompanion> syncQueue;
  final List<AppSettingsCompanion> appSettings;
}
