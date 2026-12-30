import 'dart:convert';

import 'package:amberfly/core/constants/domain_constants.dart';

class CsvImportPresetIds {
  const CsvImportPresetIds._();

  static const String standardFirefly = 'standard_firefly';
  static const String moneyManager = 'money_manager';
  static const String custom = 'custom';
}

/// Column header mappings (case-insensitive) from CSV headers to Firefly fields.
class CsvImportColumns {
  static const Set<String> _knownKeys = <String>{
    'type',
    'date',
    'amount',
    'currency_code',
    'source_name',
    'destination_name',
    'account',
    'category_name',
    'category',
    'description',
    'notes',
    'external_id',
    'tags',
  };

  const CsvImportColumns({
    this.type = 'type',
    this.date = 'date',
    this.amount = 'amount',
    this.currencyCode = 'currency_code',
    this.sourceName = 'source_name',
    this.destinationName = 'destination_name',
    this.account,
    this.categoryName = 'category_name',
    this.description = 'description',
    this.notes = 'notes',
    this.externalId = 'external_id',
    this.tags = 'tags',
  });

  final String type;
  final String date;
  final String amount;
  final String? currencyCode;
  final String? sourceName;
  final String? destinationName;
  final String? account;
  final String? categoryName;
  final String? description;
  final String? notes;
  final String? externalId;
  final String? tags;

  bool get usesSingleAccountColumn =>
      account != null && account!.trim().isNotEmpty;

  CsvImportColumns copyWith({
    String? type,
    String? date,
    String? amount,
    String? currencyCode,
    String? sourceName,
    String? destinationName,
    String? account,
    String? categoryName,
    String? description,
    String? notes,
    String? externalId,
    String? tags,
  }) {
    return CsvImportColumns(
      type: type ?? this.type,
      date: date ?? this.date,
      amount: amount ?? this.amount,
      currencyCode: currencyCode ?? this.currencyCode,
      sourceName: sourceName ?? this.sourceName,
      destinationName: destinationName ?? this.destinationName,
      account: account ?? this.account,
      categoryName: categoryName ?? this.categoryName,
      description: description ?? this.description,
      notes: notes ?? this.notes,
      externalId: externalId ?? this.externalId,
      tags: tags ?? this.tags,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'type': type,
        'date': date,
        'amount': amount,
        if (currencyCode != null && currencyCode!.isNotEmpty)
          'currency_code': currencyCode,
        if (sourceName != null && sourceName!.isNotEmpty)
          'source_name': sourceName,
        if (destinationName != null && destinationName!.isNotEmpty)
          'destination_name': destinationName,
        if (account != null && account!.isNotEmpty) 'account': account,
        if (categoryName != null && categoryName!.isNotEmpty)
          'category_name': categoryName,
        if (description != null && description!.isNotEmpty)
          'description': description,
        if (notes != null && notes!.isNotEmpty) 'notes': notes,
        if (externalId != null && externalId!.isNotEmpty)
          'external_id': externalId,
        if (tags != null && tags!.isNotEmpty) 'tags': tags,
      };

  factory CsvImportColumns.fromJson(
    Map<String, dynamic> json, {
    bool strict = false,
  }) {
    if (strict) {
      final unknown = json.keys.where((k) => !_knownKeys.contains(k)).toList();
      if (unknown.isNotEmpty) {
        throw FormatException(
          'Unknown key(s) in "columns": ${unknown.join(', ')}.',
        );
      }
    }
    String? optStr(String key) {
      final raw = json[key]?.toString().trim();
      return (raw == null || raw.isEmpty) ? null : raw;
    }

    return CsvImportColumns(
      type: optStr('type') ?? 'type',
      date: optStr('date') ?? 'date',
      amount: optStr('amount') ?? 'amount',
      currencyCode: optStr('currency_code'),
      sourceName: optStr('source_name'),
      destinationName: optStr('destination_name'),
      account: optStr('account'),
      categoryName: optStr('category_name') ?? optStr('category'),
      description: optStr('description'),
      notes: optStr('notes'),
      externalId: optStr('external_id'),
      tags: optStr('tags'),
    );
  }
}

class CsvImportRuleCondition {
  static const Set<String> _knownKeys = <String>{
    'date',
    'type',
    'category',
    'category_in',
    'amount',
    'amount_in',
    'notes_equals',
    'notes_contains_any',
  };

  const CsvImportRuleCondition({
    this.date,
    this.type,
    this.category,
    this.categoryIn = const <String>[],
    this.amount,
    this.amountIn = const <String>[],
    this.notesEquals,
    this.notesContainsAny = const <String>[],
  });

  final String? date;
  final String? type;
  final String? category;
  final List<String> categoryIn;
  final String? amount;
  final List<String> amountIn;
  final String? notesEquals;
  final List<String> notesContainsAny;

  Map<String, dynamic> toJson() => <String, dynamic>{
        if (date != null) 'date': date,
        if (type != null) 'type': type,
        if (category != null) 'category': category,
        if (categoryIn.isNotEmpty) 'category_in': categoryIn,
        if (amount != null) 'amount': amount,
        if (amountIn.isNotEmpty) 'amount_in': amountIn,
        if (notesEquals != null) 'notes_equals': notesEquals,
        if (notesContainsAny.isNotEmpty) 'notes_contains_any': notesContainsAny,
      };

  factory CsvImportRuleCondition.fromJson(
    Map<String, dynamic> json, {
    bool strict = false,
  }) {
    if (strict) {
      final unknown = json.keys.where((k) => !_knownKeys.contains(k)).toList();
      if (unknown.isNotEmpty) {
        throw FormatException(
          'Unknown key(s) in rule "when": ${unknown.join(', ')}.',
        );
      }
    }
    List<String> strList(String key) {
      final raw = json[key];
      if (raw == null) return const <String>[];
      if (raw is! List) {
        if (strict) {
          throw FormatException('Rule "when.$key" must be a JSON array.');
        }
        return const <String>[];
      }
      return raw.map((e) => e.toString().trim()).where((e) => e.isNotEmpty).toList();
    }

    String? optStr(String key) {
      final raw = json[key]?.toString().trim();
      return (raw == null || raw.isEmpty) ? null : raw;
    }

    final parsedType = optStr('type')?.toLowerCase();
    if (strict &&
        parsedType != null &&
        !CsvImportConfig.supportedTypes.contains(parsedType)) {
      throw FormatException(
        'Invalid rule "when.type": "$parsedType". '
        'Expected one of: ${CsvImportConfig.supportedTypes.join(', ')}.',
      );
    }

    return CsvImportRuleCondition(
      date: optStr('date'),
      type: parsedType,
      category: optStr('category'),
      categoryIn: strList('category_in'),
      amount: optStr('amount'),
      amountIn: strList('amount_in'),
      notesEquals: optStr('notes_equals'),
      notesContainsAny: strList('notes_contains_any'),
    );
  }
}

class CsvImportRuleAction {
  static const Set<String> _knownKeys = <String>{
    'set_type',
    'set_category',
    'set_source_name',
    'set_destination_name',
    'add_tags',
  };

  const CsvImportRuleAction({
    this.setType,
    this.setCategory,
    this.setSourceName,
    this.setDestinationName,
    this.addTags = const <String>[],
  });

  final String? setType;
  final String? setCategory;
  final String? setSourceName;
  final String? setDestinationName;
  final List<String> addTags;

  Map<String, dynamic> toJson() => <String, dynamic>{
        if (setType != null) 'set_type': setType,
        if (setCategory != null) 'set_category': setCategory,
        if (setSourceName != null) 'set_source_name': setSourceName,
        if (setDestinationName != null) 'set_destination_name': setDestinationName,
        if (addTags.isNotEmpty) 'add_tags': addTags,
      };

  factory CsvImportRuleAction.fromJson(
    Map<String, dynamic> json, {
    bool strict = false,
  }) {
    if (strict) {
      final unknown = json.keys.where((k) => !_knownKeys.contains(k)).toList();
      if (unknown.isNotEmpty) {
        throw FormatException(
          'Unknown key(s) in rule "then": ${unknown.join(', ')}.',
        );
      }
    }
    final rawTags = json['add_tags'];
    if (strict && rawTags != null && rawTags is! List) {
      throw const FormatException('Rule "then.add_tags" must be a JSON array.');
    }
    final tags = rawTags is List
        ? rawTags.map((e) => e.toString().trim()).where((e) => e.isNotEmpty).toList()
        : const <String>[];

    String? optStrNullable(String key) =>
        json.containsKey(key) ? json[key]?.toString().trim() : null;

    final setType = optStrNullable('set_type')?.toLowerCase();
    if (strict &&
        setType != null &&
        setType.isNotEmpty &&
        !CsvImportConfig.supportedTypes.contains(setType)) {
      throw FormatException(
        'Invalid rule "then.set_type": "$setType". '
        'Expected one of: ${CsvImportConfig.supportedTypes.join(', ')}.',
      );
    }

    return CsvImportRuleAction(
      setType: setType,
      setCategory: optStrNullable('set_category'),
      setSourceName: optStrNullable('set_source_name'),
      setDestinationName: optStrNullable('set_destination_name'),
      addTags: tags,
    );
  }
}

class CsvImportRule {
  const CsvImportRule({
    required this.when,
    required this.then,
  });

  final CsvImportRuleCondition when;
  final CsvImportRuleAction then;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'when': when.toJson(),
        'then': then.toJson(),
      };

  factory CsvImportRule.fromJson(
    Map<String, dynamic> json, {
    bool strict = false,
  }) {
    if (strict) {
      final unknown =
          json.keys.where((k) => k != 'when' && k != 'then').toList();
      if (unknown.isNotEmpty) {
        throw FormatException(
          'Unknown key(s) in rule: ${unknown.join(', ')}.',
        );
      }
    }
    final whenRaw = json['when'];
    final thenRaw = json['then'];
    if (whenRaw is! Map<String, dynamic> || thenRaw is! Map<String, dynamic>) {
      throw const FormatException('Each CSV rule must have "when" and "then" objects.');
    }
    return CsvImportRule(
      when: CsvImportRuleCondition.fromJson(whenRaw, strict: strict),
      then: CsvImportRuleAction.fromJson(thenRaw, strict: strict),
    );
  }
}

/// User-configurable CSV import profile stored in `app_settings`.
class CsvImportConfig {
  static const List<String> supportedDateFormats = <String>[
    'iso',
    'MMM d, yyyy h:mm a',
    'dd/MM/yyyy',
    'MM/dd/yyyy',
  ];

  static bool isSupportedDateFormat(String format) {
    final lower = format.trim().toLowerCase();
    if (lower.isEmpty || lower == 'iso') return true;
    if (supportedDateFormats.any((f) => f.toLowerCase() == lower)) return true;
    final hasSlashOrDash = lower.contains('/') || lower.contains('-');
    return hasSlashOrDash && (lower.startsWith('d') || lower.startsWith('m'));
  }

  static const Set<String> supportedTypes = <String>{
    TransactionTypes.withdrawal,
    TransactionTypes.deposit,
    TransactionTypes.transfer,
    TransactionTypes.reconciliation,
  };

  static const Set<String> _knownKeys = <String>{
    'preset_id',
    'name',
    'columns',
    'date_format',
    'type_mapping',
    'transfer_delimiter',
    'empty_category_values',
    'default_deposit_source',
    'default_withdrawal_destination',
    'reconciliation_categories',
    'expense_category_aliases',
    'expense_account_aliases',
    'revenue_account_aliases',
    'rules',
  };

  const CsvImportConfig({
    required this.presetId,
    required this.name,
    required this.columns,
    this.dateFormat = 'iso',
    this.typeMapping = const <String, String>{},
    this.transferDelimiter = '->',
    this.emptyCategoryValues = const <String>['-'],
    this.defaultDepositSource = 'General Income',
    this.defaultWithdrawalDestination = 'General Expense',
    this.reconciliationCategories = const <String>[],
    this.expenseCategoryAliases = const <String, String>{},
    this.expenseAccountAliases = const <String, String>{},
    this.revenueAccountAliases = const <String, String>{},
    this.rules = const <CsvImportRule>[],
  });

  final String presetId;
  final String name;
  final CsvImportColumns columns;
  final String dateFormat;
  final Map<String, String> typeMapping;
  final String transferDelimiter;
  final List<String> emptyCategoryValues;
  final String defaultDepositSource;
  final String defaultWithdrawalDestination;
  final List<String> reconciliationCategories;
  final Map<String, String> expenseCategoryAliases;
  final Map<String, String> expenseAccountAliases;
  final Map<String, String> revenueAccountAliases;
  final List<CsvImportRule> rules;

  factory CsvImportConfig.standardFirefly() => const CsvImportConfig(
        presetId: CsvImportPresetIds.standardFirefly,
        name: 'Standard Firefly',
        columns: CsvImportColumns(),
        dateFormat: 'iso',
      );

  factory CsvImportConfig.moneyManager() => const CsvImportConfig(
        presetId: CsvImportPresetIds.moneyManager,
        name: 'Money Manager',
        columns: CsvImportColumns(
          date: 'TIME',
          type: 'TYPE',
          amount: 'AMOUNT',
          currencyCode: null,
          sourceName: null,
          destinationName: null,
          account: 'ACCOUNT',
          categoryName: 'CATEGORY',
          description: null,
          notes: 'NOTES',
          externalId: null,
          tags: null,
        ),
        dateFormat: 'MMM d, yyyy h:mm a',
        typeMapping: <String, String>{
          '(+) Income': TransactionTypes.deposit,
          '(-) Expense': TransactionTypes.withdrawal,
          '(*) Transfer': TransactionTypes.transfer,
        },
        transferDelimiter: '->',
        emptyCategoryValues: <String>['-'],
      );

  /// Full example config exposing every supported JSON key.
  factory CsvImportConfig.sampleTemplate() => const CsvImportConfig(
        presetId: CsvImportPresetIds.custom,
        name: 'Custom Bank CSV',
        columns: CsvImportColumns(
          type: 'TYPE',
          date: 'DATE',
          amount: 'AMOUNT',
          currencyCode: 'CURRENCY',
          sourceName: 'SOURCE',
          destinationName: 'DESTINATION',
          account: null,
          categoryName: 'CATEGORY',
          description: 'DESCRIPTION',
          notes: 'NOTES',
          externalId: 'EXTERNAL_ID',
          tags: 'TAGS',
        ),
        dateFormat: 'iso',
        typeMapping: <String, String>{
          'Credit': TransactionTypes.deposit,
          'Debit': TransactionTypes.withdrawal,
          'Transfer': TransactionTypes.transfer,
        },
        transferDelimiter: '->',
        emptyCategoryValues: <String>['-'],
        defaultDepositSource: 'General Income',
        defaultWithdrawalDestination: 'General Expense',
        reconciliationCategories: <String>['Balance Adjustment'],
        expenseCategoryAliases: <String, String>{'Dining': 'Food'},
        expenseAccountAliases: <String, String>{'Dining': 'Corner Cafe'},
        revenueAccountAliases: <String, String>{'Payroll': 'Employer'},
        rules: <CsvImportRule>[
          CsvImportRule(
            when: CsvImportRuleCondition(
              type: TransactionTypes.withdrawal,
              categoryIn: <String>['Shopping'],
              notesContainsAny: <String>['refund'],
            ),
            then: CsvImportRuleAction(
              setType: TransactionTypes.deposit,
              setCategory: 'Refunds',
              addTags: <String>['refund'],
            ),
          ),
        ],
      );

  bool get hasCustomizations =>
      typeMapping.isNotEmpty ||
      reconciliationCategories.isNotEmpty ||
      expenseCategoryAliases.isNotEmpty ||
      expenseAccountAliases.isNotEmpty ||
      revenueAccountAliases.isNotEmpty ||
      rules.isNotEmpty;

  List<String> get requiredHeaders {
    final headers = <String>[
      columns.type.trim().toLowerCase(),
      columns.date.trim().toLowerCase(),
      columns.amount.trim().toLowerCase(),
    ];
    if (columns.usesSingleAccountColumn) {
      headers.add(columns.account!.trim().toLowerCase());
    } else {
      if (columns.sourceName != null && columns.sourceName!.trim().isNotEmpty) {
        headers.add(columns.sourceName!.trim().toLowerCase());
      }
      if (columns.destinationName != null &&
          columns.destinationName!.trim().isNotEmpty) {
        headers.add(columns.destinationName!.trim().toLowerCase());
      }
    }
    return headers.where((h) => h.isNotEmpty).toList();
  }

  CsvImportConfig copyWith({
    String? presetId,
    String? name,
    CsvImportColumns? columns,
    String? dateFormat,
    Map<String, String>? typeMapping,
    String? transferDelimiter,
    List<String>? emptyCategoryValues,
    String? defaultDepositSource,
    String? defaultWithdrawalDestination,
    List<String>? reconciliationCategories,
    Map<String, String>? expenseCategoryAliases,
    Map<String, String>? expenseAccountAliases,
    Map<String, String>? revenueAccountAliases,
    List<CsvImportRule>? rules,
  }) {
    return CsvImportConfig(
      presetId: presetId ?? this.presetId,
      name: name ?? this.name,
      columns: columns ?? this.columns,
      dateFormat: dateFormat ?? this.dateFormat,
      typeMapping: typeMapping ?? this.typeMapping,
      transferDelimiter: transferDelimiter ?? this.transferDelimiter,
      emptyCategoryValues: emptyCategoryValues ?? this.emptyCategoryValues,
      defaultDepositSource: defaultDepositSource ?? this.defaultDepositSource,
      defaultWithdrawalDestination:
          defaultWithdrawalDestination ?? this.defaultWithdrawalDestination,
      reconciliationCategories:
          reconciliationCategories ?? this.reconciliationCategories,
      expenseCategoryAliases:
          expenseCategoryAliases ?? this.expenseCategoryAliases,
      expenseAccountAliases:
          expenseAccountAliases ?? this.expenseAccountAliases,
      revenueAccountAliases:
          revenueAccountAliases ?? this.revenueAccountAliases,
      rules: rules ?? this.rules,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'preset_id': presetId,
        'name': name,
        'columns': columns.toJson(),
        'date_format': dateFormat,
        if (typeMapping.isNotEmpty) 'type_mapping': typeMapping,
        'transfer_delimiter': transferDelimiter,
        if (emptyCategoryValues.isNotEmpty)
          'empty_category_values': emptyCategoryValues,
        'default_deposit_source': defaultDepositSource,
        'default_withdrawal_destination': defaultWithdrawalDestination,
        if (reconciliationCategories.isNotEmpty)
          'reconciliation_categories': reconciliationCategories,
        if (expenseCategoryAliases.isNotEmpty)
          'expense_category_aliases': expenseCategoryAliases,
        if (expenseAccountAliases.isNotEmpty)
          'expense_account_aliases': expenseAccountAliases,
        if (revenueAccountAliases.isNotEmpty)
          'revenue_account_aliases': revenueAccountAliases,
        if (rules.isNotEmpty)
          'rules': rules.map((r) => r.toJson()).toList(),
      };

  String toPrettyJson() => const JsonEncoder.withIndent('  ').convert(toJson());

  factory CsvImportConfig.fromJson(
    Map<String, dynamic> json, {
    bool strict = false,
  }) {
    if (strict) {
      final unknown = json.keys.where((k) => !_knownKeys.contains(k)).toList();
      if (unknown.isNotEmpty) {
        throw FormatException(
          'Unknown config key(s): ${unknown.join(', ')}.',
        );
      }
    }

    Map<String, String> strMap(String key) {
      final raw = json[key];
      if (raw == null) return const <String, String>{};
      if (raw is! Map) {
        if (strict) {
          throw FormatException('"$key" must be a JSON object.');
        }
        return const <String, String>{};
      }
      return <String, String>{
        for (final entry in raw.entries)
          entry.key.toString().trim(): entry.value.toString().trim(),
      };
    }

    List<String> strList(String key, [List<String> fallback = const <String>[]]) {
      final raw = json[key];
      if (raw == null) return fallback;
      if (raw is! List) {
        if (strict) {
          throw FormatException('"$key" must be a JSON array.');
        }
        return fallback;
      }
      return raw.map((e) => e.toString().trim()).where((e) => e.isNotEmpty).toList();
    }

    final colsRaw = json['columns'];
    if (colsRaw is! Map<String, dynamic>) {
      throw const FormatException('CSV config must include a "columns" object.');
    }

    final typeMapping = strMap('type_mapping');
    if (strict) {
      for (final entry in typeMapping.entries) {
        final target = entry.value.toLowerCase();
        if (!supportedTypes.contains(target)) {
          throw FormatException(
            'Invalid type_mapping target "$target" for "${entry.key}". '
            'Expected one of: ${supportedTypes.join(', ')}.',
          );
        }
      }
    }

    final rulesRaw = json['rules'];
    final parsedRules = <CsvImportRule>[];
    if (rulesRaw != null) {
      if (rulesRaw is! List) {
        throw const FormatException('"rules" must be a JSON array.');
      }
      for (final item in rulesRaw) {
        if (item is! Map<String, dynamic>) {
          throw const FormatException('Each entry in "rules" must be a JSON object.');
        }
        parsedRules.add(CsvImportRule.fromJson(item, strict: strict));
      }
    }

    final presetId =
        json['preset_id']?.toString().trim().isNotEmpty == true
            ? json['preset_id'].toString().trim()
            : CsvImportPresetIds.custom;
    final name =
        json['name']?.toString().trim().isNotEmpty == true
            ? json['name'].toString().trim()
            : 'Custom';

    final dateFormatRaw = json['date_format']?.toString().trim();
    final dateFormat =
        (dateFormatRaw != null && dateFormatRaw.isNotEmpty) ? dateFormatRaw : 'iso';
    if (strict && !isSupportedDateFormat(dateFormat)) {
      throw FormatException(
        'Unsupported date_format "$dateFormat". '
        'Expected one of: ${supportedDateFormats.join(', ')}.',
      );
    }

    return CsvImportConfig(
      presetId: presetId,
      name: name,
      columns: CsvImportColumns.fromJson(colsRaw, strict: strict),
      dateFormat: dateFormat,
      typeMapping: typeMapping,
      transferDelimiter:
          json['transfer_delimiter']?.toString().trim().isNotEmpty == true
              ? json['transfer_delimiter'].toString().trim()
              : '->',
      emptyCategoryValues: strList('empty_category_values', const <String>['-']),
      defaultDepositSource:
          json['default_deposit_source']?.toString().trim().isNotEmpty == true
              ? json['default_deposit_source'].toString().trim()
              : 'General Income',
      defaultWithdrawalDestination:
          json['default_withdrawal_destination']?.toString().trim().isNotEmpty == true
              ? json['default_withdrawal_destination'].toString().trim()
              : 'General Expense',
      reconciliationCategories: strList('reconciliation_categories'),
      expenseCategoryAliases: strMap('expense_category_aliases'),
      expenseAccountAliases: strMap('expense_account_aliases'),
      revenueAccountAliases: strMap('revenue_account_aliases'),
      rules: parsedRules,
    );
  }

  static CsvImportConfig parseJson(String rawJson, {bool strict = false}) {
    final trimmed = rawJson.trim();
    if (trimmed.isEmpty) {
      throw const FormatException('CSV config JSON is empty.');
    }
    final decoded = jsonDecode(trimmed);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('CSV config must be a JSON object.');
    }
    return CsvImportConfig.fromJson(decoded, strict: strict);
  }
}
