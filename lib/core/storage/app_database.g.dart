// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CurrenciesTable extends Currencies
    with TableInfo<$CurrenciesTable, Currency> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CurrenciesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _symbolMeta = const VerificationMeta('symbol');
  @override
  late final GeneratedColumn<String> symbol = GeneratedColumn<String>(
    'symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _decimalPlacesMeta = const VerificationMeta(
    'decimalPlaces',
  );
  @override
  late final GeneratedColumn<int> decimalPlaces = GeneratedColumn<int>(
    'decimal_places',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isPrimaryMeta = const VerificationMeta(
    'isPrimary',
  );
  @override
  late final GeneratedColumn<bool> isPrimary = GeneratedColumn<bool>(
    'is_primary',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_primary" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    code,
    name,
    symbol,
    decimalPlaces,
    enabled,
    isPrimary,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'currencies';
  @override
  VerificationContext validateIntegrity(
    Insertable<Currency> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('symbol')) {
      context.handle(
        _symbolMeta,
        symbol.isAcceptableOrUnknown(data['symbol']!, _symbolMeta),
      );
    } else if (isInserting) {
      context.missing(_symbolMeta);
    }
    if (data.containsKey('decimal_places')) {
      context.handle(
        _decimalPlacesMeta,
        decimalPlaces.isAcceptableOrUnknown(
          data['decimal_places']!,
          _decimalPlacesMeta,
        ),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('is_primary')) {
      context.handle(
        _isPrimaryMeta,
        isPrimary.isAcceptableOrUnknown(data['is_primary']!, _isPrimaryMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Currency map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Currency(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      symbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symbol'],
      )!,
      decimalPlaces: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}decimal_places'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      isPrimary: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_primary'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $CurrenciesTable createAlias(String alias) {
    return $CurrenciesTable(attachedDatabase, alias);
  }
}

class Currency extends DataClass implements Insertable<Currency> {
  final String id;
  final String code;
  final String name;
  final String symbol;
  final int decimalPlaces;
  final bool enabled;
  final bool isPrimary;
  final String? updatedAt;
  const Currency({
    required this.id,
    required this.code,
    required this.name,
    required this.symbol,
    required this.decimalPlaces,
    required this.enabled,
    required this.isPrimary,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    map['symbol'] = Variable<String>(symbol);
    map['decimal_places'] = Variable<int>(decimalPlaces);
    map['enabled'] = Variable<bool>(enabled);
    map['is_primary'] = Variable<bool>(isPrimary);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    return map;
  }

  CurrenciesCompanion toCompanion(bool nullToAbsent) {
    return CurrenciesCompanion(
      id: Value(id),
      code: Value(code),
      name: Value(name),
      symbol: Value(symbol),
      decimalPlaces: Value(decimalPlaces),
      enabled: Value(enabled),
      isPrimary: Value(isPrimary),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory Currency.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Currency(
      id: serializer.fromJson<String>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      symbol: serializer.fromJson<String>(json['symbol']),
      decimalPlaces: serializer.fromJson<int>(json['decimalPlaces']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      isPrimary: serializer.fromJson<bool>(json['isPrimary']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'symbol': serializer.toJson<String>(symbol),
      'decimalPlaces': serializer.toJson<int>(decimalPlaces),
      'enabled': serializer.toJson<bool>(enabled),
      'isPrimary': serializer.toJson<bool>(isPrimary),
      'updatedAt': serializer.toJson<String?>(updatedAt),
    };
  }

  Currency copyWith({
    String? id,
    String? code,
    String? name,
    String? symbol,
    int? decimalPlaces,
    bool? enabled,
    bool? isPrimary,
    Value<String?> updatedAt = const Value.absent(),
  }) => Currency(
    id: id ?? this.id,
    code: code ?? this.code,
    name: name ?? this.name,
    symbol: symbol ?? this.symbol,
    decimalPlaces: decimalPlaces ?? this.decimalPlaces,
    enabled: enabled ?? this.enabled,
    isPrimary: isPrimary ?? this.isPrimary,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  Currency copyWithCompanion(CurrenciesCompanion data) {
    return Currency(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      symbol: data.symbol.present ? data.symbol.value : this.symbol,
      decimalPlaces: data.decimalPlaces.present
          ? data.decimalPlaces.value
          : this.decimalPlaces,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      isPrimary: data.isPrimary.present ? data.isPrimary.value : this.isPrimary,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Currency(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('symbol: $symbol, ')
          ..write('decimalPlaces: $decimalPlaces, ')
          ..write('enabled: $enabled, ')
          ..write('isPrimary: $isPrimary, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    code,
    name,
    symbol,
    decimalPlaces,
    enabled,
    isPrimary,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Currency &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name &&
          other.symbol == this.symbol &&
          other.decimalPlaces == this.decimalPlaces &&
          other.enabled == this.enabled &&
          other.isPrimary == this.isPrimary &&
          other.updatedAt == this.updatedAt);
}

class CurrenciesCompanion extends UpdateCompanion<Currency> {
  final Value<String> id;
  final Value<String> code;
  final Value<String> name;
  final Value<String> symbol;
  final Value<int> decimalPlaces;
  final Value<bool> enabled;
  final Value<bool> isPrimary;
  final Value<String?> updatedAt;
  final Value<int> rowid;
  const CurrenciesCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.symbol = const Value.absent(),
    this.decimalPlaces = const Value.absent(),
    this.enabled = const Value.absent(),
    this.isPrimary = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CurrenciesCompanion.insert({
    required String id,
    required String code,
    required String name,
    required String symbol,
    this.decimalPlaces = const Value.absent(),
    this.enabled = const Value.absent(),
    this.isPrimary = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       code = Value(code),
       name = Value(name),
       symbol = Value(symbol);
  static Insertable<Currency> custom({
    Expression<String>? id,
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? symbol,
    Expression<int>? decimalPlaces,
    Expression<bool>? enabled,
    Expression<bool>? isPrimary,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (symbol != null) 'symbol': symbol,
      if (decimalPlaces != null) 'decimal_places': decimalPlaces,
      if (enabled != null) 'enabled': enabled,
      if (isPrimary != null) 'is_primary': isPrimary,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CurrenciesCompanion copyWith({
    Value<String>? id,
    Value<String>? code,
    Value<String>? name,
    Value<String>? symbol,
    Value<int>? decimalPlaces,
    Value<bool>? enabled,
    Value<bool>? isPrimary,
    Value<String?>? updatedAt,
    Value<int>? rowid,
  }) {
    return CurrenciesCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      symbol: symbol ?? this.symbol,
      decimalPlaces: decimalPlaces ?? this.decimalPlaces,
      enabled: enabled ?? this.enabled,
      isPrimary: isPrimary ?? this.isPrimary,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (symbol.present) {
      map['symbol'] = Variable<String>(symbol.value);
    }
    if (decimalPlaces.present) {
      map['decimal_places'] = Variable<int>(decimalPlaces.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (isPrimary.present) {
      map['is_primary'] = Variable<bool>(isPrimary.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CurrenciesCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('symbol: $symbol, ')
          ..write('decimalPlaces: $decimalPlaces, ')
          ..write('enabled: $enabled, ')
          ..write('isPrimary: $isPrimary, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AccountsTable extends Accounts with TableInfo<$AccountsTable, Account> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountRoleMeta = const VerificationMeta(
    'accountRole',
  );
  @override
  late final GeneratedColumn<String> accountRole = GeneratedColumn<String>(
    'account_role',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _includeNetWorthMeta = const VerificationMeta(
    'includeNetWorth',
  );
  @override
  late final GeneratedColumn<bool> includeNetWorth = GeneratedColumn<bool>(
    'include_net_worth',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("include_net_worth" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _objectHasCurrencySettingMeta =
      const VerificationMeta('objectHasCurrencySetting');
  @override
  late final GeneratedColumn<bool> objectHasCurrencySetting =
      GeneratedColumn<bool>(
        'object_has_currency_setting',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("object_has_currency_setting" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _currencyIdMeta = const VerificationMeta(
    'currencyId',
  );
  @override
  late final GeneratedColumn<String> currencyId = GeneratedColumn<String>(
    'currency_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyNameMeta = const VerificationMeta(
    'currencyName',
  );
  @override
  late final GeneratedColumn<String> currencyName = GeneratedColumn<String>(
    'currency_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _currencySymbolMeta = const VerificationMeta(
    'currencySymbol',
  );
  @override
  late final GeneratedColumn<String> currencySymbol = GeneratedColumn<String>(
    'currency_symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyDecimalPlacesMeta =
      const VerificationMeta('currencyDecimalPlaces');
  @override
  late final GeneratedColumn<int> currencyDecimalPlaces = GeneratedColumn<int>(
    'currency_decimal_places',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _primaryCurrencyIdMeta = const VerificationMeta(
    'primaryCurrencyId',
  );
  @override
  late final GeneratedColumn<String> primaryCurrencyId =
      GeneratedColumn<String>(
        'primary_currency_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _primaryCurrencyCodeMeta =
      const VerificationMeta('primaryCurrencyCode');
  @override
  late final GeneratedColumn<String> primaryCurrencyCode =
      GeneratedColumn<String>(
        'primary_currency_code',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _primaryCurrencySymbolMeta =
      const VerificationMeta('primaryCurrencySymbol');
  @override
  late final GeneratedColumn<String> primaryCurrencySymbol =
      GeneratedColumn<String>(
        'primary_currency_symbol',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _primaryCurrencyDecimalPlacesMeta =
      const VerificationMeta('primaryCurrencyDecimalPlaces');
  @override
  late final GeneratedColumn<int> primaryCurrencyDecimalPlaces =
      GeneratedColumn<int>(
        'primary_currency_decimal_places',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _currentBalanceMinorMeta =
      const VerificationMeta('currentBalanceMinor');
  @override
  late final GeneratedColumn<int> currentBalanceMinor = GeneratedColumn<int>(
    'current_balance_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pcCurrentBalanceMinorMeta =
      const VerificationMeta('pcCurrentBalanceMinor');
  @override
  late final GeneratedColumn<int> pcCurrentBalanceMinor = GeneratedColumn<int>(
    'pc_current_balance_minor',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _openingBalanceMinorMeta =
      const VerificationMeta('openingBalanceMinor');
  @override
  late final GeneratedColumn<int> openingBalanceMinor = GeneratedColumn<int>(
    'opening_balance_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _virtualBalanceMinorMeta =
      const VerificationMeta('virtualBalanceMinor');
  @override
  late final GeneratedColumn<int> virtualBalanceMinor = GeneratedColumn<int>(
    'virtual_balance_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _creditCardTypeMeta = const VerificationMeta(
    'creditCardType',
  );
  @override
  late final GeneratedColumn<String> creditCardType = GeneratedColumn<String>(
    'credit_card_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _liabilityTypeMeta = const VerificationMeta(
    'liabilityType',
  );
  @override
  late final GeneratedColumn<String> liabilityType = GeneratedColumn<String>(
    'liability_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _liabilityDirectionMeta =
      const VerificationMeta('liabilityDirection');
  @override
  late final GeneratedColumn<String> liabilityDirection =
      GeneratedColumn<String>(
        'liability_direction',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastActivityMeta = const VerificationMeta(
    'lastActivity',
  );
  @override
  late final GeneratedColumn<String> lastActivity = GeneratedColumn<String>(
    'last_activity',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    type,
    accountRole,
    active,
    includeNetWorth,
    objectHasCurrencySetting,
    currencyId,
    currencyCode,
    currencyName,
    currencySymbol,
    currencyDecimalPlaces,
    primaryCurrencyId,
    primaryCurrencyCode,
    primaryCurrencySymbol,
    primaryCurrencyDecimalPlaces,
    currentBalanceMinor,
    pcCurrentBalanceMinor,
    openingBalanceMinor,
    virtualBalanceMinor,
    creditCardType,
    liabilityType,
    liabilityDirection,
    notes,
    lastActivity,
    updatedAt,
    syncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accounts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Account> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('account_role')) {
      context.handle(
        _accountRoleMeta,
        accountRole.isAcceptableOrUnknown(
          data['account_role']!,
          _accountRoleMeta,
        ),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    if (data.containsKey('include_net_worth')) {
      context.handle(
        _includeNetWorthMeta,
        includeNetWorth.isAcceptableOrUnknown(
          data['include_net_worth']!,
          _includeNetWorthMeta,
        ),
      );
    }
    if (data.containsKey('object_has_currency_setting')) {
      context.handle(
        _objectHasCurrencySettingMeta,
        objectHasCurrencySetting.isAcceptableOrUnknown(
          data['object_has_currency_setting']!,
          _objectHasCurrencySettingMeta,
        ),
      );
    }
    if (data.containsKey('currency_id')) {
      context.handle(
        _currencyIdMeta,
        currencyId.isAcceptableOrUnknown(data['currency_id']!, _currencyIdMeta),
      );
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('currency_name')) {
      context.handle(
        _currencyNameMeta,
        currencyName.isAcceptableOrUnknown(
          data['currency_name']!,
          _currencyNameMeta,
        ),
      );
    }
    if (data.containsKey('currency_symbol')) {
      context.handle(
        _currencySymbolMeta,
        currencySymbol.isAcceptableOrUnknown(
          data['currency_symbol']!,
          _currencySymbolMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencySymbolMeta);
    }
    if (data.containsKey('currency_decimal_places')) {
      context.handle(
        _currencyDecimalPlacesMeta,
        currencyDecimalPlaces.isAcceptableOrUnknown(
          data['currency_decimal_places']!,
          _currencyDecimalPlacesMeta,
        ),
      );
    }
    if (data.containsKey('primary_currency_id')) {
      context.handle(
        _primaryCurrencyIdMeta,
        primaryCurrencyId.isAcceptableOrUnknown(
          data['primary_currency_id']!,
          _primaryCurrencyIdMeta,
        ),
      );
    }
    if (data.containsKey('primary_currency_code')) {
      context.handle(
        _primaryCurrencyCodeMeta,
        primaryCurrencyCode.isAcceptableOrUnknown(
          data['primary_currency_code']!,
          _primaryCurrencyCodeMeta,
        ),
      );
    }
    if (data.containsKey('primary_currency_symbol')) {
      context.handle(
        _primaryCurrencySymbolMeta,
        primaryCurrencySymbol.isAcceptableOrUnknown(
          data['primary_currency_symbol']!,
          _primaryCurrencySymbolMeta,
        ),
      );
    }
    if (data.containsKey('primary_currency_decimal_places')) {
      context.handle(
        _primaryCurrencyDecimalPlacesMeta,
        primaryCurrencyDecimalPlaces.isAcceptableOrUnknown(
          data['primary_currency_decimal_places']!,
          _primaryCurrencyDecimalPlacesMeta,
        ),
      );
    }
    if (data.containsKey('current_balance_minor')) {
      context.handle(
        _currentBalanceMinorMeta,
        currentBalanceMinor.isAcceptableOrUnknown(
          data['current_balance_minor']!,
          _currentBalanceMinorMeta,
        ),
      );
    }
    if (data.containsKey('pc_current_balance_minor')) {
      context.handle(
        _pcCurrentBalanceMinorMeta,
        pcCurrentBalanceMinor.isAcceptableOrUnknown(
          data['pc_current_balance_minor']!,
          _pcCurrentBalanceMinorMeta,
        ),
      );
    }
    if (data.containsKey('opening_balance_minor')) {
      context.handle(
        _openingBalanceMinorMeta,
        openingBalanceMinor.isAcceptableOrUnknown(
          data['opening_balance_minor']!,
          _openingBalanceMinorMeta,
        ),
      );
    }
    if (data.containsKey('virtual_balance_minor')) {
      context.handle(
        _virtualBalanceMinorMeta,
        virtualBalanceMinor.isAcceptableOrUnknown(
          data['virtual_balance_minor']!,
          _virtualBalanceMinorMeta,
        ),
      );
    }
    if (data.containsKey('credit_card_type')) {
      context.handle(
        _creditCardTypeMeta,
        creditCardType.isAcceptableOrUnknown(
          data['credit_card_type']!,
          _creditCardTypeMeta,
        ),
      );
    }
    if (data.containsKey('liability_type')) {
      context.handle(
        _liabilityTypeMeta,
        liabilityType.isAcceptableOrUnknown(
          data['liability_type']!,
          _liabilityTypeMeta,
        ),
      );
    }
    if (data.containsKey('liability_direction')) {
      context.handle(
        _liabilityDirectionMeta,
        liabilityDirection.isAcceptableOrUnknown(
          data['liability_direction']!,
          _liabilityDirectionMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('last_activity')) {
      context.handle(
        _lastActivityMeta,
        lastActivity.isAcceptableOrUnknown(
          data['last_activity']!,
          _lastActivityMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Account map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Account(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      accountRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_role'],
      ),
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      includeNetWorth: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}include_net_worth'],
      )!,
      objectHasCurrencySetting: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}object_has_currency_setting'],
      )!,
      currencyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_id'],
      ),
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      currencyName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_name'],
      )!,
      currencySymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_symbol'],
      )!,
      currencyDecimalPlaces: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}currency_decimal_places'],
      )!,
      primaryCurrencyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_currency_id'],
      ),
      primaryCurrencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_currency_code'],
      ),
      primaryCurrencySymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_currency_symbol'],
      ),
      primaryCurrencyDecimalPlaces: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}primary_currency_decimal_places'],
      ),
      currentBalanceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_balance_minor'],
      )!,
      pcCurrentBalanceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pc_current_balance_minor'],
      ),
      openingBalanceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}opening_balance_minor'],
      )!,
      virtualBalanceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}virtual_balance_minor'],
      )!,
      creditCardType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}credit_card_type'],
      ),
      liabilityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}liability_type'],
      ),
      liabilityDirection: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}liability_direction'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      lastActivity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_activity'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
    );
  }

  @override
  $AccountsTable createAlias(String alias) {
    return $AccountsTable(attachedDatabase, alias);
  }
}

class Account extends DataClass implements Insertable<Account> {
  final String id;
  final String name;
  final String type;
  final String? accountRole;
  final bool active;
  final bool includeNetWorth;
  final bool objectHasCurrencySetting;
  final String? currencyId;
  final String currencyCode;
  final String currencyName;
  final String currencySymbol;
  final int currencyDecimalPlaces;
  final String? primaryCurrencyId;
  final String? primaryCurrencyCode;
  final String? primaryCurrencySymbol;
  final int? primaryCurrencyDecimalPlaces;
  final int currentBalanceMinor;
  final int? pcCurrentBalanceMinor;
  final int openingBalanceMinor;
  final int virtualBalanceMinor;
  final String? creditCardType;
  final String? liabilityType;
  final String? liabilityDirection;
  final String? notes;
  final String? lastActivity;
  final String? updatedAt;
  final DateTime? syncedAt;
  const Account({
    required this.id,
    required this.name,
    required this.type,
    this.accountRole,
    required this.active,
    required this.includeNetWorth,
    required this.objectHasCurrencySetting,
    this.currencyId,
    required this.currencyCode,
    required this.currencyName,
    required this.currencySymbol,
    required this.currencyDecimalPlaces,
    this.primaryCurrencyId,
    this.primaryCurrencyCode,
    this.primaryCurrencySymbol,
    this.primaryCurrencyDecimalPlaces,
    required this.currentBalanceMinor,
    this.pcCurrentBalanceMinor,
    required this.openingBalanceMinor,
    required this.virtualBalanceMinor,
    this.creditCardType,
    this.liabilityType,
    this.liabilityDirection,
    this.notes,
    this.lastActivity,
    this.updatedAt,
    this.syncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || accountRole != null) {
      map['account_role'] = Variable<String>(accountRole);
    }
    map['active'] = Variable<bool>(active);
    map['include_net_worth'] = Variable<bool>(includeNetWorth);
    map['object_has_currency_setting'] = Variable<bool>(
      objectHasCurrencySetting,
    );
    if (!nullToAbsent || currencyId != null) {
      map['currency_id'] = Variable<String>(currencyId);
    }
    map['currency_code'] = Variable<String>(currencyCode);
    map['currency_name'] = Variable<String>(currencyName);
    map['currency_symbol'] = Variable<String>(currencySymbol);
    map['currency_decimal_places'] = Variable<int>(currencyDecimalPlaces);
    if (!nullToAbsent || primaryCurrencyId != null) {
      map['primary_currency_id'] = Variable<String>(primaryCurrencyId);
    }
    if (!nullToAbsent || primaryCurrencyCode != null) {
      map['primary_currency_code'] = Variable<String>(primaryCurrencyCode);
    }
    if (!nullToAbsent || primaryCurrencySymbol != null) {
      map['primary_currency_symbol'] = Variable<String>(primaryCurrencySymbol);
    }
    if (!nullToAbsent || primaryCurrencyDecimalPlaces != null) {
      map['primary_currency_decimal_places'] = Variable<int>(
        primaryCurrencyDecimalPlaces,
      );
    }
    map['current_balance_minor'] = Variable<int>(currentBalanceMinor);
    if (!nullToAbsent || pcCurrentBalanceMinor != null) {
      map['pc_current_balance_minor'] = Variable<int>(pcCurrentBalanceMinor);
    }
    map['opening_balance_minor'] = Variable<int>(openingBalanceMinor);
    map['virtual_balance_minor'] = Variable<int>(virtualBalanceMinor);
    if (!nullToAbsent || creditCardType != null) {
      map['credit_card_type'] = Variable<String>(creditCardType);
    }
    if (!nullToAbsent || liabilityType != null) {
      map['liability_type'] = Variable<String>(liabilityType);
    }
    if (!nullToAbsent || liabilityDirection != null) {
      map['liability_direction'] = Variable<String>(liabilityDirection);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || lastActivity != null) {
      map['last_activity'] = Variable<String>(lastActivity);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    return map;
  }

  AccountsCompanion toCompanion(bool nullToAbsent) {
    return AccountsCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      accountRole: accountRole == null && nullToAbsent
          ? const Value.absent()
          : Value(accountRole),
      active: Value(active),
      includeNetWorth: Value(includeNetWorth),
      objectHasCurrencySetting: Value(objectHasCurrencySetting),
      currencyId: currencyId == null && nullToAbsent
          ? const Value.absent()
          : Value(currencyId),
      currencyCode: Value(currencyCode),
      currencyName: Value(currencyName),
      currencySymbol: Value(currencySymbol),
      currencyDecimalPlaces: Value(currencyDecimalPlaces),
      primaryCurrencyId: primaryCurrencyId == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryCurrencyId),
      primaryCurrencyCode: primaryCurrencyCode == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryCurrencyCode),
      primaryCurrencySymbol: primaryCurrencySymbol == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryCurrencySymbol),
      primaryCurrencyDecimalPlaces:
          primaryCurrencyDecimalPlaces == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryCurrencyDecimalPlaces),
      currentBalanceMinor: Value(currentBalanceMinor),
      pcCurrentBalanceMinor: pcCurrentBalanceMinor == null && nullToAbsent
          ? const Value.absent()
          : Value(pcCurrentBalanceMinor),
      openingBalanceMinor: Value(openingBalanceMinor),
      virtualBalanceMinor: Value(virtualBalanceMinor),
      creditCardType: creditCardType == null && nullToAbsent
          ? const Value.absent()
          : Value(creditCardType),
      liabilityType: liabilityType == null && nullToAbsent
          ? const Value.absent()
          : Value(liabilityType),
      liabilityDirection: liabilityDirection == null && nullToAbsent
          ? const Value.absent()
          : Value(liabilityDirection),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      lastActivity: lastActivity == null && nullToAbsent
          ? const Value.absent()
          : Value(lastActivity),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
    );
  }

  factory Account.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Account(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      accountRole: serializer.fromJson<String?>(json['accountRole']),
      active: serializer.fromJson<bool>(json['active']),
      includeNetWorth: serializer.fromJson<bool>(json['includeNetWorth']),
      objectHasCurrencySetting: serializer.fromJson<bool>(
        json['objectHasCurrencySetting'],
      ),
      currencyId: serializer.fromJson<String?>(json['currencyId']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      currencyName: serializer.fromJson<String>(json['currencyName']),
      currencySymbol: serializer.fromJson<String>(json['currencySymbol']),
      currencyDecimalPlaces: serializer.fromJson<int>(
        json['currencyDecimalPlaces'],
      ),
      primaryCurrencyId: serializer.fromJson<String?>(
        json['primaryCurrencyId'],
      ),
      primaryCurrencyCode: serializer.fromJson<String?>(
        json['primaryCurrencyCode'],
      ),
      primaryCurrencySymbol: serializer.fromJson<String?>(
        json['primaryCurrencySymbol'],
      ),
      primaryCurrencyDecimalPlaces: serializer.fromJson<int?>(
        json['primaryCurrencyDecimalPlaces'],
      ),
      currentBalanceMinor: serializer.fromJson<int>(
        json['currentBalanceMinor'],
      ),
      pcCurrentBalanceMinor: serializer.fromJson<int?>(
        json['pcCurrentBalanceMinor'],
      ),
      openingBalanceMinor: serializer.fromJson<int>(
        json['openingBalanceMinor'],
      ),
      virtualBalanceMinor: serializer.fromJson<int>(
        json['virtualBalanceMinor'],
      ),
      creditCardType: serializer.fromJson<String?>(json['creditCardType']),
      liabilityType: serializer.fromJson<String?>(json['liabilityType']),
      liabilityDirection: serializer.fromJson<String?>(
        json['liabilityDirection'],
      ),
      notes: serializer.fromJson<String?>(json['notes']),
      lastActivity: serializer.fromJson<String?>(json['lastActivity']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'accountRole': serializer.toJson<String?>(accountRole),
      'active': serializer.toJson<bool>(active),
      'includeNetWorth': serializer.toJson<bool>(includeNetWorth),
      'objectHasCurrencySetting': serializer.toJson<bool>(
        objectHasCurrencySetting,
      ),
      'currencyId': serializer.toJson<String?>(currencyId),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'currencyName': serializer.toJson<String>(currencyName),
      'currencySymbol': serializer.toJson<String>(currencySymbol),
      'currencyDecimalPlaces': serializer.toJson<int>(currencyDecimalPlaces),
      'primaryCurrencyId': serializer.toJson<String?>(primaryCurrencyId),
      'primaryCurrencyCode': serializer.toJson<String?>(primaryCurrencyCode),
      'primaryCurrencySymbol': serializer.toJson<String?>(
        primaryCurrencySymbol,
      ),
      'primaryCurrencyDecimalPlaces': serializer.toJson<int?>(
        primaryCurrencyDecimalPlaces,
      ),
      'currentBalanceMinor': serializer.toJson<int>(currentBalanceMinor),
      'pcCurrentBalanceMinor': serializer.toJson<int?>(pcCurrentBalanceMinor),
      'openingBalanceMinor': serializer.toJson<int>(openingBalanceMinor),
      'virtualBalanceMinor': serializer.toJson<int>(virtualBalanceMinor),
      'creditCardType': serializer.toJson<String?>(creditCardType),
      'liabilityType': serializer.toJson<String?>(liabilityType),
      'liabilityDirection': serializer.toJson<String?>(liabilityDirection),
      'notes': serializer.toJson<String?>(notes),
      'lastActivity': serializer.toJson<String?>(lastActivity),
      'updatedAt': serializer.toJson<String?>(updatedAt),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
    };
  }

  Account copyWith({
    String? id,
    String? name,
    String? type,
    Value<String?> accountRole = const Value.absent(),
    bool? active,
    bool? includeNetWorth,
    bool? objectHasCurrencySetting,
    Value<String?> currencyId = const Value.absent(),
    String? currencyCode,
    String? currencyName,
    String? currencySymbol,
    int? currencyDecimalPlaces,
    Value<String?> primaryCurrencyId = const Value.absent(),
    Value<String?> primaryCurrencyCode = const Value.absent(),
    Value<String?> primaryCurrencySymbol = const Value.absent(),
    Value<int?> primaryCurrencyDecimalPlaces = const Value.absent(),
    int? currentBalanceMinor,
    Value<int?> pcCurrentBalanceMinor = const Value.absent(),
    int? openingBalanceMinor,
    int? virtualBalanceMinor,
    Value<String?> creditCardType = const Value.absent(),
    Value<String?> liabilityType = const Value.absent(),
    Value<String?> liabilityDirection = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<String?> lastActivity = const Value.absent(),
    Value<String?> updatedAt = const Value.absent(),
    Value<DateTime?> syncedAt = const Value.absent(),
  }) => Account(
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    accountRole: accountRole.present ? accountRole.value : this.accountRole,
    active: active ?? this.active,
    includeNetWorth: includeNetWorth ?? this.includeNetWorth,
    objectHasCurrencySetting:
        objectHasCurrencySetting ?? this.objectHasCurrencySetting,
    currencyId: currencyId.present ? currencyId.value : this.currencyId,
    currencyCode: currencyCode ?? this.currencyCode,
    currencyName: currencyName ?? this.currencyName,
    currencySymbol: currencySymbol ?? this.currencySymbol,
    currencyDecimalPlaces: currencyDecimalPlaces ?? this.currencyDecimalPlaces,
    primaryCurrencyId: primaryCurrencyId.present
        ? primaryCurrencyId.value
        : this.primaryCurrencyId,
    primaryCurrencyCode: primaryCurrencyCode.present
        ? primaryCurrencyCode.value
        : this.primaryCurrencyCode,
    primaryCurrencySymbol: primaryCurrencySymbol.present
        ? primaryCurrencySymbol.value
        : this.primaryCurrencySymbol,
    primaryCurrencyDecimalPlaces: primaryCurrencyDecimalPlaces.present
        ? primaryCurrencyDecimalPlaces.value
        : this.primaryCurrencyDecimalPlaces,
    currentBalanceMinor: currentBalanceMinor ?? this.currentBalanceMinor,
    pcCurrentBalanceMinor: pcCurrentBalanceMinor.present
        ? pcCurrentBalanceMinor.value
        : this.pcCurrentBalanceMinor,
    openingBalanceMinor: openingBalanceMinor ?? this.openingBalanceMinor,
    virtualBalanceMinor: virtualBalanceMinor ?? this.virtualBalanceMinor,
    creditCardType: creditCardType.present
        ? creditCardType.value
        : this.creditCardType,
    liabilityType: liabilityType.present
        ? liabilityType.value
        : this.liabilityType,
    liabilityDirection: liabilityDirection.present
        ? liabilityDirection.value
        : this.liabilityDirection,
    notes: notes.present ? notes.value : this.notes,
    lastActivity: lastActivity.present ? lastActivity.value : this.lastActivity,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
  );
  Account copyWithCompanion(AccountsCompanion data) {
    return Account(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      accountRole: data.accountRole.present
          ? data.accountRole.value
          : this.accountRole,
      active: data.active.present ? data.active.value : this.active,
      includeNetWorth: data.includeNetWorth.present
          ? data.includeNetWorth.value
          : this.includeNetWorth,
      objectHasCurrencySetting: data.objectHasCurrencySetting.present
          ? data.objectHasCurrencySetting.value
          : this.objectHasCurrencySetting,
      currencyId: data.currencyId.present
          ? data.currencyId.value
          : this.currencyId,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      currencyName: data.currencyName.present
          ? data.currencyName.value
          : this.currencyName,
      currencySymbol: data.currencySymbol.present
          ? data.currencySymbol.value
          : this.currencySymbol,
      currencyDecimalPlaces: data.currencyDecimalPlaces.present
          ? data.currencyDecimalPlaces.value
          : this.currencyDecimalPlaces,
      primaryCurrencyId: data.primaryCurrencyId.present
          ? data.primaryCurrencyId.value
          : this.primaryCurrencyId,
      primaryCurrencyCode: data.primaryCurrencyCode.present
          ? data.primaryCurrencyCode.value
          : this.primaryCurrencyCode,
      primaryCurrencySymbol: data.primaryCurrencySymbol.present
          ? data.primaryCurrencySymbol.value
          : this.primaryCurrencySymbol,
      primaryCurrencyDecimalPlaces: data.primaryCurrencyDecimalPlaces.present
          ? data.primaryCurrencyDecimalPlaces.value
          : this.primaryCurrencyDecimalPlaces,
      currentBalanceMinor: data.currentBalanceMinor.present
          ? data.currentBalanceMinor.value
          : this.currentBalanceMinor,
      pcCurrentBalanceMinor: data.pcCurrentBalanceMinor.present
          ? data.pcCurrentBalanceMinor.value
          : this.pcCurrentBalanceMinor,
      openingBalanceMinor: data.openingBalanceMinor.present
          ? data.openingBalanceMinor.value
          : this.openingBalanceMinor,
      virtualBalanceMinor: data.virtualBalanceMinor.present
          ? data.virtualBalanceMinor.value
          : this.virtualBalanceMinor,
      creditCardType: data.creditCardType.present
          ? data.creditCardType.value
          : this.creditCardType,
      liabilityType: data.liabilityType.present
          ? data.liabilityType.value
          : this.liabilityType,
      liabilityDirection: data.liabilityDirection.present
          ? data.liabilityDirection.value
          : this.liabilityDirection,
      notes: data.notes.present ? data.notes.value : this.notes,
      lastActivity: data.lastActivity.present
          ? data.lastActivity.value
          : this.lastActivity,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Account(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('accountRole: $accountRole, ')
          ..write('active: $active, ')
          ..write('includeNetWorth: $includeNetWorth, ')
          ..write('objectHasCurrencySetting: $objectHasCurrencySetting, ')
          ..write('currencyId: $currencyId, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('currencyName: $currencyName, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('currencyDecimalPlaces: $currencyDecimalPlaces, ')
          ..write('primaryCurrencyId: $primaryCurrencyId, ')
          ..write('primaryCurrencyCode: $primaryCurrencyCode, ')
          ..write('primaryCurrencySymbol: $primaryCurrencySymbol, ')
          ..write(
            'primaryCurrencyDecimalPlaces: $primaryCurrencyDecimalPlaces, ',
          )
          ..write('currentBalanceMinor: $currentBalanceMinor, ')
          ..write('pcCurrentBalanceMinor: $pcCurrentBalanceMinor, ')
          ..write('openingBalanceMinor: $openingBalanceMinor, ')
          ..write('virtualBalanceMinor: $virtualBalanceMinor, ')
          ..write('creditCardType: $creditCardType, ')
          ..write('liabilityType: $liabilityType, ')
          ..write('liabilityDirection: $liabilityDirection, ')
          ..write('notes: $notes, ')
          ..write('lastActivity: $lastActivity, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    name,
    type,
    accountRole,
    active,
    includeNetWorth,
    objectHasCurrencySetting,
    currencyId,
    currencyCode,
    currencyName,
    currencySymbol,
    currencyDecimalPlaces,
    primaryCurrencyId,
    primaryCurrencyCode,
    primaryCurrencySymbol,
    primaryCurrencyDecimalPlaces,
    currentBalanceMinor,
    pcCurrentBalanceMinor,
    openingBalanceMinor,
    virtualBalanceMinor,
    creditCardType,
    liabilityType,
    liabilityDirection,
    notes,
    lastActivity,
    updatedAt,
    syncedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Account &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.accountRole == this.accountRole &&
          other.active == this.active &&
          other.includeNetWorth == this.includeNetWorth &&
          other.objectHasCurrencySetting == this.objectHasCurrencySetting &&
          other.currencyId == this.currencyId &&
          other.currencyCode == this.currencyCode &&
          other.currencyName == this.currencyName &&
          other.currencySymbol == this.currencySymbol &&
          other.currencyDecimalPlaces == this.currencyDecimalPlaces &&
          other.primaryCurrencyId == this.primaryCurrencyId &&
          other.primaryCurrencyCode == this.primaryCurrencyCode &&
          other.primaryCurrencySymbol == this.primaryCurrencySymbol &&
          other.primaryCurrencyDecimalPlaces ==
              this.primaryCurrencyDecimalPlaces &&
          other.currentBalanceMinor == this.currentBalanceMinor &&
          other.pcCurrentBalanceMinor == this.pcCurrentBalanceMinor &&
          other.openingBalanceMinor == this.openingBalanceMinor &&
          other.virtualBalanceMinor == this.virtualBalanceMinor &&
          other.creditCardType == this.creditCardType &&
          other.liabilityType == this.liabilityType &&
          other.liabilityDirection == this.liabilityDirection &&
          other.notes == this.notes &&
          other.lastActivity == this.lastActivity &&
          other.updatedAt == this.updatedAt &&
          other.syncedAt == this.syncedAt);
}

class AccountsCompanion extends UpdateCompanion<Account> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> type;
  final Value<String?> accountRole;
  final Value<bool> active;
  final Value<bool> includeNetWorth;
  final Value<bool> objectHasCurrencySetting;
  final Value<String?> currencyId;
  final Value<String> currencyCode;
  final Value<String> currencyName;
  final Value<String> currencySymbol;
  final Value<int> currencyDecimalPlaces;
  final Value<String?> primaryCurrencyId;
  final Value<String?> primaryCurrencyCode;
  final Value<String?> primaryCurrencySymbol;
  final Value<int?> primaryCurrencyDecimalPlaces;
  final Value<int> currentBalanceMinor;
  final Value<int?> pcCurrentBalanceMinor;
  final Value<int> openingBalanceMinor;
  final Value<int> virtualBalanceMinor;
  final Value<String?> creditCardType;
  final Value<String?> liabilityType;
  final Value<String?> liabilityDirection;
  final Value<String?> notes;
  final Value<String?> lastActivity;
  final Value<String?> updatedAt;
  final Value<DateTime?> syncedAt;
  final Value<int> rowid;
  const AccountsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.accountRole = const Value.absent(),
    this.active = const Value.absent(),
    this.includeNetWorth = const Value.absent(),
    this.objectHasCurrencySetting = const Value.absent(),
    this.currencyId = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.currencyName = const Value.absent(),
    this.currencySymbol = const Value.absent(),
    this.currencyDecimalPlaces = const Value.absent(),
    this.primaryCurrencyId = const Value.absent(),
    this.primaryCurrencyCode = const Value.absent(),
    this.primaryCurrencySymbol = const Value.absent(),
    this.primaryCurrencyDecimalPlaces = const Value.absent(),
    this.currentBalanceMinor = const Value.absent(),
    this.pcCurrentBalanceMinor = const Value.absent(),
    this.openingBalanceMinor = const Value.absent(),
    this.virtualBalanceMinor = const Value.absent(),
    this.creditCardType = const Value.absent(),
    this.liabilityType = const Value.absent(),
    this.liabilityDirection = const Value.absent(),
    this.notes = const Value.absent(),
    this.lastActivity = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AccountsCompanion.insert({
    required String id,
    required String name,
    required String type,
    this.accountRole = const Value.absent(),
    this.active = const Value.absent(),
    this.includeNetWorth = const Value.absent(),
    this.objectHasCurrencySetting = const Value.absent(),
    this.currencyId = const Value.absent(),
    required String currencyCode,
    this.currencyName = const Value.absent(),
    required String currencySymbol,
    this.currencyDecimalPlaces = const Value.absent(),
    this.primaryCurrencyId = const Value.absent(),
    this.primaryCurrencyCode = const Value.absent(),
    this.primaryCurrencySymbol = const Value.absent(),
    this.primaryCurrencyDecimalPlaces = const Value.absent(),
    this.currentBalanceMinor = const Value.absent(),
    this.pcCurrentBalanceMinor = const Value.absent(),
    this.openingBalanceMinor = const Value.absent(),
    this.virtualBalanceMinor = const Value.absent(),
    this.creditCardType = const Value.absent(),
    this.liabilityType = const Value.absent(),
    this.liabilityDirection = const Value.absent(),
    this.notes = const Value.absent(),
    this.lastActivity = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       type = Value(type),
       currencyCode = Value(currencyCode),
       currencySymbol = Value(currencySymbol);
  static Insertable<Account> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? accountRole,
    Expression<bool>? active,
    Expression<bool>? includeNetWorth,
    Expression<bool>? objectHasCurrencySetting,
    Expression<String>? currencyId,
    Expression<String>? currencyCode,
    Expression<String>? currencyName,
    Expression<String>? currencySymbol,
    Expression<int>? currencyDecimalPlaces,
    Expression<String>? primaryCurrencyId,
    Expression<String>? primaryCurrencyCode,
    Expression<String>? primaryCurrencySymbol,
    Expression<int>? primaryCurrencyDecimalPlaces,
    Expression<int>? currentBalanceMinor,
    Expression<int>? pcCurrentBalanceMinor,
    Expression<int>? openingBalanceMinor,
    Expression<int>? virtualBalanceMinor,
    Expression<String>? creditCardType,
    Expression<String>? liabilityType,
    Expression<String>? liabilityDirection,
    Expression<String>? notes,
    Expression<String>? lastActivity,
    Expression<String>? updatedAt,
    Expression<DateTime>? syncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (accountRole != null) 'account_role': accountRole,
      if (active != null) 'active': active,
      if (includeNetWorth != null) 'include_net_worth': includeNetWorth,
      if (objectHasCurrencySetting != null)
        'object_has_currency_setting': objectHasCurrencySetting,
      if (currencyId != null) 'currency_id': currencyId,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (currencyName != null) 'currency_name': currencyName,
      if (currencySymbol != null) 'currency_symbol': currencySymbol,
      if (currencyDecimalPlaces != null)
        'currency_decimal_places': currencyDecimalPlaces,
      if (primaryCurrencyId != null) 'primary_currency_id': primaryCurrencyId,
      if (primaryCurrencyCode != null)
        'primary_currency_code': primaryCurrencyCode,
      if (primaryCurrencySymbol != null)
        'primary_currency_symbol': primaryCurrencySymbol,
      if (primaryCurrencyDecimalPlaces != null)
        'primary_currency_decimal_places': primaryCurrencyDecimalPlaces,
      if (currentBalanceMinor != null)
        'current_balance_minor': currentBalanceMinor,
      if (pcCurrentBalanceMinor != null)
        'pc_current_balance_minor': pcCurrentBalanceMinor,
      if (openingBalanceMinor != null)
        'opening_balance_minor': openingBalanceMinor,
      if (virtualBalanceMinor != null)
        'virtual_balance_minor': virtualBalanceMinor,
      if (creditCardType != null) 'credit_card_type': creditCardType,
      if (liabilityType != null) 'liability_type': liabilityType,
      if (liabilityDirection != null) 'liability_direction': liabilityDirection,
      if (notes != null) 'notes': notes,
      if (lastActivity != null) 'last_activity': lastActivity,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AccountsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? type,
    Value<String?>? accountRole,
    Value<bool>? active,
    Value<bool>? includeNetWorth,
    Value<bool>? objectHasCurrencySetting,
    Value<String?>? currencyId,
    Value<String>? currencyCode,
    Value<String>? currencyName,
    Value<String>? currencySymbol,
    Value<int>? currencyDecimalPlaces,
    Value<String?>? primaryCurrencyId,
    Value<String?>? primaryCurrencyCode,
    Value<String?>? primaryCurrencySymbol,
    Value<int?>? primaryCurrencyDecimalPlaces,
    Value<int>? currentBalanceMinor,
    Value<int?>? pcCurrentBalanceMinor,
    Value<int>? openingBalanceMinor,
    Value<int>? virtualBalanceMinor,
    Value<String?>? creditCardType,
    Value<String?>? liabilityType,
    Value<String?>? liabilityDirection,
    Value<String?>? notes,
    Value<String?>? lastActivity,
    Value<String?>? updatedAt,
    Value<DateTime?>? syncedAt,
    Value<int>? rowid,
  }) {
    return AccountsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      accountRole: accountRole ?? this.accountRole,
      active: active ?? this.active,
      includeNetWorth: includeNetWorth ?? this.includeNetWorth,
      objectHasCurrencySetting:
          objectHasCurrencySetting ?? this.objectHasCurrencySetting,
      currencyId: currencyId ?? this.currencyId,
      currencyCode: currencyCode ?? this.currencyCode,
      currencyName: currencyName ?? this.currencyName,
      currencySymbol: currencySymbol ?? this.currencySymbol,
      currencyDecimalPlaces:
          currencyDecimalPlaces ?? this.currencyDecimalPlaces,
      primaryCurrencyId: primaryCurrencyId ?? this.primaryCurrencyId,
      primaryCurrencyCode: primaryCurrencyCode ?? this.primaryCurrencyCode,
      primaryCurrencySymbol:
          primaryCurrencySymbol ?? this.primaryCurrencySymbol,
      primaryCurrencyDecimalPlaces:
          primaryCurrencyDecimalPlaces ?? this.primaryCurrencyDecimalPlaces,
      currentBalanceMinor: currentBalanceMinor ?? this.currentBalanceMinor,
      pcCurrentBalanceMinor:
          pcCurrentBalanceMinor ?? this.pcCurrentBalanceMinor,
      openingBalanceMinor: openingBalanceMinor ?? this.openingBalanceMinor,
      virtualBalanceMinor: virtualBalanceMinor ?? this.virtualBalanceMinor,
      creditCardType: creditCardType ?? this.creditCardType,
      liabilityType: liabilityType ?? this.liabilityType,
      liabilityDirection: liabilityDirection ?? this.liabilityDirection,
      notes: notes ?? this.notes,
      lastActivity: lastActivity ?? this.lastActivity,
      updatedAt: updatedAt ?? this.updatedAt,
      syncedAt: syncedAt ?? this.syncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (accountRole.present) {
      map['account_role'] = Variable<String>(accountRole.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (includeNetWorth.present) {
      map['include_net_worth'] = Variable<bool>(includeNetWorth.value);
    }
    if (objectHasCurrencySetting.present) {
      map['object_has_currency_setting'] = Variable<bool>(
        objectHasCurrencySetting.value,
      );
    }
    if (currencyId.present) {
      map['currency_id'] = Variable<String>(currencyId.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (currencyName.present) {
      map['currency_name'] = Variable<String>(currencyName.value);
    }
    if (currencySymbol.present) {
      map['currency_symbol'] = Variable<String>(currencySymbol.value);
    }
    if (currencyDecimalPlaces.present) {
      map['currency_decimal_places'] = Variable<int>(
        currencyDecimalPlaces.value,
      );
    }
    if (primaryCurrencyId.present) {
      map['primary_currency_id'] = Variable<String>(primaryCurrencyId.value);
    }
    if (primaryCurrencyCode.present) {
      map['primary_currency_code'] = Variable<String>(
        primaryCurrencyCode.value,
      );
    }
    if (primaryCurrencySymbol.present) {
      map['primary_currency_symbol'] = Variable<String>(
        primaryCurrencySymbol.value,
      );
    }
    if (primaryCurrencyDecimalPlaces.present) {
      map['primary_currency_decimal_places'] = Variable<int>(
        primaryCurrencyDecimalPlaces.value,
      );
    }
    if (currentBalanceMinor.present) {
      map['current_balance_minor'] = Variable<int>(currentBalanceMinor.value);
    }
    if (pcCurrentBalanceMinor.present) {
      map['pc_current_balance_minor'] = Variable<int>(
        pcCurrentBalanceMinor.value,
      );
    }
    if (openingBalanceMinor.present) {
      map['opening_balance_minor'] = Variable<int>(openingBalanceMinor.value);
    }
    if (virtualBalanceMinor.present) {
      map['virtual_balance_minor'] = Variable<int>(virtualBalanceMinor.value);
    }
    if (creditCardType.present) {
      map['credit_card_type'] = Variable<String>(creditCardType.value);
    }
    if (liabilityType.present) {
      map['liability_type'] = Variable<String>(liabilityType.value);
    }
    if (liabilityDirection.present) {
      map['liability_direction'] = Variable<String>(liabilityDirection.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (lastActivity.present) {
      map['last_activity'] = Variable<String>(lastActivity.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('accountRole: $accountRole, ')
          ..write('active: $active, ')
          ..write('includeNetWorth: $includeNetWorth, ')
          ..write('objectHasCurrencySetting: $objectHasCurrencySetting, ')
          ..write('currencyId: $currencyId, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('currencyName: $currencyName, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('currencyDecimalPlaces: $currencyDecimalPlaces, ')
          ..write('primaryCurrencyId: $primaryCurrencyId, ')
          ..write('primaryCurrencyCode: $primaryCurrencyCode, ')
          ..write('primaryCurrencySymbol: $primaryCurrencySymbol, ')
          ..write(
            'primaryCurrencyDecimalPlaces: $primaryCurrencyDecimalPlaces, ',
          )
          ..write('currentBalanceMinor: $currentBalanceMinor, ')
          ..write('pcCurrentBalanceMinor: $pcCurrentBalanceMinor, ')
          ..write('openingBalanceMinor: $openingBalanceMinor, ')
          ..write('virtualBalanceMinor: $virtualBalanceMinor, ')
          ..write('creditCardType: $creditCardType, ')
          ..write('liabilityType: $liabilityType, ')
          ..write('liabilityDirection: $liabilityDirection, ')
          ..write('notes: $notes, ')
          ..write('lastActivity: $lastActivity, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AccountMetaTable extends AccountMeta
    with TableInfo<$AccountMetaTable, AccountMetaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountMetaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _localRoleMeta = const VerificationMeta(
    'localRole',
  );
  @override
  late final GeneratedColumn<String> localRole = GeneratedColumn<String>(
    'local_role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _reserveMinorMeta = const VerificationMeta(
    'reserveMinor',
  );
  @override
  late final GeneratedColumn<int> reserveMinor = GeneratedColumn<int>(
    'reserve_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _displayOrderMeta = const VerificationMeta(
    'displayOrder',
  );
  @override
  late final GeneratedColumn<int> displayOrder = GeneratedColumn<int>(
    'display_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    localRole,
    reserveMinor,
    displayOrder,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'account_meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<AccountMetaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('local_role')) {
      context.handle(
        _localRoleMeta,
        localRole.isAcceptableOrUnknown(data['local_role']!, _localRoleMeta),
      );
    }
    if (data.containsKey('reserve_minor')) {
      context.handle(
        _reserveMinorMeta,
        reserveMinor.isAcceptableOrUnknown(
          data['reserve_minor']!,
          _reserveMinorMeta,
        ),
      );
    }
    if (data.containsKey('display_order')) {
      context.handle(
        _displayOrderMeta,
        displayOrder.isAcceptableOrUnknown(
          data['display_order']!,
          _displayOrderMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {accountId};
  @override
  AccountMetaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AccountMetaData(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      localRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_role'],
      )!,
      reserveMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reserve_minor'],
      )!,
      displayOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}display_order'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AccountMetaTable createAlias(String alias) {
    return $AccountMetaTable(attachedDatabase, alias);
  }
}

class AccountMetaData extends DataClass implements Insertable<AccountMetaData> {
  final String accountId;
  final String localRole;
  final int reserveMinor;
  final int displayOrder;
  final DateTime updatedAt;
  const AccountMetaData({
    required this.accountId,
    required this.localRole,
    required this.reserveMinor,
    required this.displayOrder,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<String>(accountId);
    map['local_role'] = Variable<String>(localRole);
    map['reserve_minor'] = Variable<int>(reserveMinor);
    map['display_order'] = Variable<int>(displayOrder);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AccountMetaCompanion toCompanion(bool nullToAbsent) {
    return AccountMetaCompanion(
      accountId: Value(accountId),
      localRole: Value(localRole),
      reserveMinor: Value(reserveMinor),
      displayOrder: Value(displayOrder),
      updatedAt: Value(updatedAt),
    );
  }

  factory AccountMetaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AccountMetaData(
      accountId: serializer.fromJson<String>(json['accountId']),
      localRole: serializer.fromJson<String>(json['localRole']),
      reserveMinor: serializer.fromJson<int>(json['reserveMinor']),
      displayOrder: serializer.fromJson<int>(json['displayOrder']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<String>(accountId),
      'localRole': serializer.toJson<String>(localRole),
      'reserveMinor': serializer.toJson<int>(reserveMinor),
      'displayOrder': serializer.toJson<int>(displayOrder),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AccountMetaData copyWith({
    String? accountId,
    String? localRole,
    int? reserveMinor,
    int? displayOrder,
    DateTime? updatedAt,
  }) => AccountMetaData(
    accountId: accountId ?? this.accountId,
    localRole: localRole ?? this.localRole,
    reserveMinor: reserveMinor ?? this.reserveMinor,
    displayOrder: displayOrder ?? this.displayOrder,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AccountMetaData copyWithCompanion(AccountMetaCompanion data) {
    return AccountMetaData(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      localRole: data.localRole.present ? data.localRole.value : this.localRole,
      reserveMinor: data.reserveMinor.present
          ? data.reserveMinor.value
          : this.reserveMinor,
      displayOrder: data.displayOrder.present
          ? data.displayOrder.value
          : this.displayOrder,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AccountMetaData(')
          ..write('accountId: $accountId, ')
          ..write('localRole: $localRole, ')
          ..write('reserveMinor: $reserveMinor, ')
          ..write('displayOrder: $displayOrder, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(accountId, localRole, reserveMinor, displayOrder, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AccountMetaData &&
          other.accountId == this.accountId &&
          other.localRole == this.localRole &&
          other.reserveMinor == this.reserveMinor &&
          other.displayOrder == this.displayOrder &&
          other.updatedAt == this.updatedAt);
}

class AccountMetaCompanion extends UpdateCompanion<AccountMetaData> {
  final Value<String> accountId;
  final Value<String> localRole;
  final Value<int> reserveMinor;
  final Value<int> displayOrder;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AccountMetaCompanion({
    this.accountId = const Value.absent(),
    this.localRole = const Value.absent(),
    this.reserveMinor = const Value.absent(),
    this.displayOrder = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AccountMetaCompanion.insert({
    required String accountId,
    this.localRole = const Value.absent(),
    this.reserveMinor = const Value.absent(),
    this.displayOrder = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : accountId = Value(accountId),
       updatedAt = Value(updatedAt);
  static Insertable<AccountMetaData> custom({
    Expression<String>? accountId,
    Expression<String>? localRole,
    Expression<int>? reserveMinor,
    Expression<int>? displayOrder,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (localRole != null) 'local_role': localRole,
      if (reserveMinor != null) 'reserve_minor': reserveMinor,
      if (displayOrder != null) 'display_order': displayOrder,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AccountMetaCompanion copyWith({
    Value<String>? accountId,
    Value<String>? localRole,
    Value<int>? reserveMinor,
    Value<int>? displayOrder,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return AccountMetaCompanion(
      accountId: accountId ?? this.accountId,
      localRole: localRole ?? this.localRole,
      reserveMinor: reserveMinor ?? this.reserveMinor,
      displayOrder: displayOrder ?? this.displayOrder,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (localRole.present) {
      map['local_role'] = Variable<String>(localRole.value);
    }
    if (reserveMinor.present) {
      map['reserve_minor'] = Variable<int>(reserveMinor.value);
    }
    if (displayOrder.present) {
      map['display_order'] = Variable<int>(displayOrder.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountMetaCompanion(')
          ..write('accountId: $accountId, ')
          ..write('localRole: $localRole, ')
          ..write('reserveMinor: $reserveMinor, ')
          ..write('displayOrder: $displayOrder, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, Category> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _objectHasCurrencySettingMeta =
      const VerificationMeta('objectHasCurrencySetting');
  @override
  late final GeneratedColumn<bool> objectHasCurrencySetting =
      GeneratedColumn<bool>(
        'object_has_currency_setting',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("object_has_currency_setting" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _primaryCurrencyCodeMeta =
      const VerificationMeta('primaryCurrencyCode');
  @override
  late final GeneratedColumn<String> primaryCurrencyCode =
      GeneratedColumn<String>(
        'primary_currency_code',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _primaryCurrencySymbolMeta =
      const VerificationMeta('primaryCurrencySymbol');
  @override
  late final GeneratedColumn<String> primaryCurrencySymbol =
      GeneratedColumn<String>(
        'primary_currency_symbol',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _primaryCurrencyDecimalPlacesMeta =
      const VerificationMeta('primaryCurrencyDecimalPlaces');
  @override
  late final GeneratedColumn<int> primaryCurrencyDecimalPlaces =
      GeneratedColumn<int>(
        'primary_currency_decimal_places',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    color,
    notes,
    objectHasCurrencySetting,
    primaryCurrencyCode,
    primaryCurrencySymbol,
    primaryCurrencyDecimalPlaces,
    updatedAt,
    syncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<Category> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('object_has_currency_setting')) {
      context.handle(
        _objectHasCurrencySettingMeta,
        objectHasCurrencySetting.isAcceptableOrUnknown(
          data['object_has_currency_setting']!,
          _objectHasCurrencySettingMeta,
        ),
      );
    }
    if (data.containsKey('primary_currency_code')) {
      context.handle(
        _primaryCurrencyCodeMeta,
        primaryCurrencyCode.isAcceptableOrUnknown(
          data['primary_currency_code']!,
          _primaryCurrencyCodeMeta,
        ),
      );
    }
    if (data.containsKey('primary_currency_symbol')) {
      context.handle(
        _primaryCurrencySymbolMeta,
        primaryCurrencySymbol.isAcceptableOrUnknown(
          data['primary_currency_symbol']!,
          _primaryCurrencySymbolMeta,
        ),
      );
    }
    if (data.containsKey('primary_currency_decimal_places')) {
      context.handle(
        _primaryCurrencyDecimalPlacesMeta,
        primaryCurrencyDecimalPlaces.isAcceptableOrUnknown(
          data['primary_currency_decimal_places']!,
          _primaryCurrencyDecimalPlacesMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Category map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Category(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      objectHasCurrencySetting: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}object_has_currency_setting'],
      )!,
      primaryCurrencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_currency_code'],
      ),
      primaryCurrencySymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_currency_symbol'],
      ),
      primaryCurrencyDecimalPlaces: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}primary_currency_decimal_places'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class Category extends DataClass implements Insertable<Category> {
  final String id;
  final String name;
  final String? color;
  final String? notes;
  final bool objectHasCurrencySetting;
  final String? primaryCurrencyCode;
  final String? primaryCurrencySymbol;
  final int? primaryCurrencyDecimalPlaces;
  final String? updatedAt;
  final DateTime? syncedAt;
  const Category({
    required this.id,
    required this.name,
    this.color,
    this.notes,
    required this.objectHasCurrencySetting,
    this.primaryCurrencyCode,
    this.primaryCurrencySymbol,
    this.primaryCurrencyDecimalPlaces,
    this.updatedAt,
    this.syncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['object_has_currency_setting'] = Variable<bool>(
      objectHasCurrencySetting,
    );
    if (!nullToAbsent || primaryCurrencyCode != null) {
      map['primary_currency_code'] = Variable<String>(primaryCurrencyCode);
    }
    if (!nullToAbsent || primaryCurrencySymbol != null) {
      map['primary_currency_symbol'] = Variable<String>(primaryCurrencySymbol);
    }
    if (!nullToAbsent || primaryCurrencyDecimalPlaces != null) {
      map['primary_currency_decimal_places'] = Variable<int>(
        primaryCurrencyDecimalPlaces,
      );
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      name: Value(name),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      objectHasCurrencySetting: Value(objectHasCurrencySetting),
      primaryCurrencyCode: primaryCurrencyCode == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryCurrencyCode),
      primaryCurrencySymbol: primaryCurrencySymbol == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryCurrencySymbol),
      primaryCurrencyDecimalPlaces:
          primaryCurrencyDecimalPlaces == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryCurrencyDecimalPlaces),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
    );
  }

  factory Category.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Category(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      color: serializer.fromJson<String?>(json['color']),
      notes: serializer.fromJson<String?>(json['notes']),
      objectHasCurrencySetting: serializer.fromJson<bool>(
        json['objectHasCurrencySetting'],
      ),
      primaryCurrencyCode: serializer.fromJson<String?>(
        json['primaryCurrencyCode'],
      ),
      primaryCurrencySymbol: serializer.fromJson<String?>(
        json['primaryCurrencySymbol'],
      ),
      primaryCurrencyDecimalPlaces: serializer.fromJson<int?>(
        json['primaryCurrencyDecimalPlaces'],
      ),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'color': serializer.toJson<String?>(color),
      'notes': serializer.toJson<String?>(notes),
      'objectHasCurrencySetting': serializer.toJson<bool>(
        objectHasCurrencySetting,
      ),
      'primaryCurrencyCode': serializer.toJson<String?>(primaryCurrencyCode),
      'primaryCurrencySymbol': serializer.toJson<String?>(
        primaryCurrencySymbol,
      ),
      'primaryCurrencyDecimalPlaces': serializer.toJson<int?>(
        primaryCurrencyDecimalPlaces,
      ),
      'updatedAt': serializer.toJson<String?>(updatedAt),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
    };
  }

  Category copyWith({
    String? id,
    String? name,
    Value<String?> color = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? objectHasCurrencySetting,
    Value<String?> primaryCurrencyCode = const Value.absent(),
    Value<String?> primaryCurrencySymbol = const Value.absent(),
    Value<int?> primaryCurrencyDecimalPlaces = const Value.absent(),
    Value<String?> updatedAt = const Value.absent(),
    Value<DateTime?> syncedAt = const Value.absent(),
  }) => Category(
    id: id ?? this.id,
    name: name ?? this.name,
    color: color.present ? color.value : this.color,
    notes: notes.present ? notes.value : this.notes,
    objectHasCurrencySetting:
        objectHasCurrencySetting ?? this.objectHasCurrencySetting,
    primaryCurrencyCode: primaryCurrencyCode.present
        ? primaryCurrencyCode.value
        : this.primaryCurrencyCode,
    primaryCurrencySymbol: primaryCurrencySymbol.present
        ? primaryCurrencySymbol.value
        : this.primaryCurrencySymbol,
    primaryCurrencyDecimalPlaces: primaryCurrencyDecimalPlaces.present
        ? primaryCurrencyDecimalPlaces.value
        : this.primaryCurrencyDecimalPlaces,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
  );
  Category copyWithCompanion(CategoriesCompanion data) {
    return Category(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      color: data.color.present ? data.color.value : this.color,
      notes: data.notes.present ? data.notes.value : this.notes,
      objectHasCurrencySetting: data.objectHasCurrencySetting.present
          ? data.objectHasCurrencySetting.value
          : this.objectHasCurrencySetting,
      primaryCurrencyCode: data.primaryCurrencyCode.present
          ? data.primaryCurrencyCode.value
          : this.primaryCurrencyCode,
      primaryCurrencySymbol: data.primaryCurrencySymbol.present
          ? data.primaryCurrencySymbol.value
          : this.primaryCurrencySymbol,
      primaryCurrencyDecimalPlaces: data.primaryCurrencyDecimalPlaces.present
          ? data.primaryCurrencyDecimalPlaces.value
          : this.primaryCurrencyDecimalPlaces,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Category(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('notes: $notes, ')
          ..write('objectHasCurrencySetting: $objectHasCurrencySetting, ')
          ..write('primaryCurrencyCode: $primaryCurrencyCode, ')
          ..write('primaryCurrencySymbol: $primaryCurrencySymbol, ')
          ..write(
            'primaryCurrencyDecimalPlaces: $primaryCurrencyDecimalPlaces, ',
          )
          ..write('updatedAt: $updatedAt, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    color,
    notes,
    objectHasCurrencySetting,
    primaryCurrencyCode,
    primaryCurrencySymbol,
    primaryCurrencyDecimalPlaces,
    updatedAt,
    syncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Category &&
          other.id == this.id &&
          other.name == this.name &&
          other.color == this.color &&
          other.notes == this.notes &&
          other.objectHasCurrencySetting == this.objectHasCurrencySetting &&
          other.primaryCurrencyCode == this.primaryCurrencyCode &&
          other.primaryCurrencySymbol == this.primaryCurrencySymbol &&
          other.primaryCurrencyDecimalPlaces ==
              this.primaryCurrencyDecimalPlaces &&
          other.updatedAt == this.updatedAt &&
          other.syncedAt == this.syncedAt);
}

class CategoriesCompanion extends UpdateCompanion<Category> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> color;
  final Value<String?> notes;
  final Value<bool> objectHasCurrencySetting;
  final Value<String?> primaryCurrencyCode;
  final Value<String?> primaryCurrencySymbol;
  final Value<int?> primaryCurrencyDecimalPlaces;
  final Value<String?> updatedAt;
  final Value<DateTime?> syncedAt;
  final Value<int> rowid;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.color = const Value.absent(),
    this.notes = const Value.absent(),
    this.objectHasCurrencySetting = const Value.absent(),
    this.primaryCurrencyCode = const Value.absent(),
    this.primaryCurrencySymbol = const Value.absent(),
    this.primaryCurrencyDecimalPlaces = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriesCompanion.insert({
    required String id,
    required String name,
    this.color = const Value.absent(),
    this.notes = const Value.absent(),
    this.objectHasCurrencySetting = const Value.absent(),
    this.primaryCurrencyCode = const Value.absent(),
    this.primaryCurrencySymbol = const Value.absent(),
    this.primaryCurrencyDecimalPlaces = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name);
  static Insertable<Category> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? color,
    Expression<String>? notes,
    Expression<bool>? objectHasCurrencySetting,
    Expression<String>? primaryCurrencyCode,
    Expression<String>? primaryCurrencySymbol,
    Expression<int>? primaryCurrencyDecimalPlaces,
    Expression<String>? updatedAt,
    Expression<DateTime>? syncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (color != null) 'color': color,
      if (notes != null) 'notes': notes,
      if (objectHasCurrencySetting != null)
        'object_has_currency_setting': objectHasCurrencySetting,
      if (primaryCurrencyCode != null)
        'primary_currency_code': primaryCurrencyCode,
      if (primaryCurrencySymbol != null)
        'primary_currency_symbol': primaryCurrencySymbol,
      if (primaryCurrencyDecimalPlaces != null)
        'primary_currency_decimal_places': primaryCurrencyDecimalPlaces,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? color,
    Value<String?>? notes,
    Value<bool>? objectHasCurrencySetting,
    Value<String?>? primaryCurrencyCode,
    Value<String?>? primaryCurrencySymbol,
    Value<int?>? primaryCurrencyDecimalPlaces,
    Value<String?>? updatedAt,
    Value<DateTime?>? syncedAt,
    Value<int>? rowid,
  }) {
    return CategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      notes: notes ?? this.notes,
      objectHasCurrencySetting:
          objectHasCurrencySetting ?? this.objectHasCurrencySetting,
      primaryCurrencyCode: primaryCurrencyCode ?? this.primaryCurrencyCode,
      primaryCurrencySymbol:
          primaryCurrencySymbol ?? this.primaryCurrencySymbol,
      primaryCurrencyDecimalPlaces:
          primaryCurrencyDecimalPlaces ?? this.primaryCurrencyDecimalPlaces,
      updatedAt: updatedAt ?? this.updatedAt,
      syncedAt: syncedAt ?? this.syncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (objectHasCurrencySetting.present) {
      map['object_has_currency_setting'] = Variable<bool>(
        objectHasCurrencySetting.value,
      );
    }
    if (primaryCurrencyCode.present) {
      map['primary_currency_code'] = Variable<String>(
        primaryCurrencyCode.value,
      );
    }
    if (primaryCurrencySymbol.present) {
      map['primary_currency_symbol'] = Variable<String>(
        primaryCurrencySymbol.value,
      );
    }
    if (primaryCurrencyDecimalPlaces.present) {
      map['primary_currency_decimal_places'] = Variable<int>(
        primaryCurrencyDecimalPlaces.value,
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('notes: $notes, ')
          ..write('objectHasCurrencySetting: $objectHasCurrencySetting, ')
          ..write('primaryCurrencyCode: $primaryCurrencyCode, ')
          ..write('primaryCurrencySymbol: $primaryCurrencySymbol, ')
          ..write(
            'primaryCurrencyDecimalPlaces: $primaryCurrencyDecimalPlaces, ',
          )
          ..write('updatedAt: $updatedAt, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BudgetsTable extends Budgets with TableInfo<$BudgetsTable, Budget> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BudgetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _orderMeta = const VerificationMeta('order');
  @override
  late final GeneratedColumn<int> order = GeneratedColumn<int>(
    'order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoBudgetTypeMeta = const VerificationMeta(
    'autoBudgetType',
  );
  @override
  late final GeneratedColumn<String> autoBudgetType = GeneratedColumn<String>(
    'auto_budget_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoBudgetPeriodMeta = const VerificationMeta(
    'autoBudgetPeriod',
  );
  @override
  late final GeneratedColumn<String> autoBudgetPeriod = GeneratedColumn<String>(
    'auto_budget_period',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    active,
    order,
    notes,
    autoBudgetType,
    autoBudgetPeriod,
    updatedAt,
    syncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'budgets';
  @override
  VerificationContext validateIntegrity(
    Insertable<Budget> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    if (data.containsKey('order')) {
      context.handle(
        _orderMeta,
        order.isAcceptableOrUnknown(data['order']!, _orderMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('auto_budget_type')) {
      context.handle(
        _autoBudgetTypeMeta,
        autoBudgetType.isAcceptableOrUnknown(
          data['auto_budget_type']!,
          _autoBudgetTypeMeta,
        ),
      );
    }
    if (data.containsKey('auto_budget_period')) {
      context.handle(
        _autoBudgetPeriodMeta,
        autoBudgetPeriod.isAcceptableOrUnknown(
          data['auto_budget_period']!,
          _autoBudgetPeriodMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Budget map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Budget(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      order: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      autoBudgetType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}auto_budget_type'],
      ),
      autoBudgetPeriod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}auto_budget_period'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
    );
  }

  @override
  $BudgetsTable createAlias(String alias) {
    return $BudgetsTable(attachedDatabase, alias);
  }
}

class Budget extends DataClass implements Insertable<Budget> {
  final String id;
  final String name;
  final bool active;
  final int order;
  final String? notes;
  final String? autoBudgetType;
  final String? autoBudgetPeriod;
  final String? updatedAt;
  final DateTime? syncedAt;
  const Budget({
    required this.id,
    required this.name,
    required this.active,
    required this.order,
    this.notes,
    this.autoBudgetType,
    this.autoBudgetPeriod,
    this.updatedAt,
    this.syncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['active'] = Variable<bool>(active);
    map['order'] = Variable<int>(order);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || autoBudgetType != null) {
      map['auto_budget_type'] = Variable<String>(autoBudgetType);
    }
    if (!nullToAbsent || autoBudgetPeriod != null) {
      map['auto_budget_period'] = Variable<String>(autoBudgetPeriod);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    return map;
  }

  BudgetsCompanion toCompanion(bool nullToAbsent) {
    return BudgetsCompanion(
      id: Value(id),
      name: Value(name),
      active: Value(active),
      order: Value(order),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      autoBudgetType: autoBudgetType == null && nullToAbsent
          ? const Value.absent()
          : Value(autoBudgetType),
      autoBudgetPeriod: autoBudgetPeriod == null && nullToAbsent
          ? const Value.absent()
          : Value(autoBudgetPeriod),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
    );
  }

  factory Budget.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Budget(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      active: serializer.fromJson<bool>(json['active']),
      order: serializer.fromJson<int>(json['order']),
      notes: serializer.fromJson<String?>(json['notes']),
      autoBudgetType: serializer.fromJson<String?>(json['autoBudgetType']),
      autoBudgetPeriod: serializer.fromJson<String?>(json['autoBudgetPeriod']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'active': serializer.toJson<bool>(active),
      'order': serializer.toJson<int>(order),
      'notes': serializer.toJson<String?>(notes),
      'autoBudgetType': serializer.toJson<String?>(autoBudgetType),
      'autoBudgetPeriod': serializer.toJson<String?>(autoBudgetPeriod),
      'updatedAt': serializer.toJson<String?>(updatedAt),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
    };
  }

  Budget copyWith({
    String? id,
    String? name,
    bool? active,
    int? order,
    Value<String?> notes = const Value.absent(),
    Value<String?> autoBudgetType = const Value.absent(),
    Value<String?> autoBudgetPeriod = const Value.absent(),
    Value<String?> updatedAt = const Value.absent(),
    Value<DateTime?> syncedAt = const Value.absent(),
  }) => Budget(
    id: id ?? this.id,
    name: name ?? this.name,
    active: active ?? this.active,
    order: order ?? this.order,
    notes: notes.present ? notes.value : this.notes,
    autoBudgetType: autoBudgetType.present
        ? autoBudgetType.value
        : this.autoBudgetType,
    autoBudgetPeriod: autoBudgetPeriod.present
        ? autoBudgetPeriod.value
        : this.autoBudgetPeriod,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
  );
  Budget copyWithCompanion(BudgetsCompanion data) {
    return Budget(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      active: data.active.present ? data.active.value : this.active,
      order: data.order.present ? data.order.value : this.order,
      notes: data.notes.present ? data.notes.value : this.notes,
      autoBudgetType: data.autoBudgetType.present
          ? data.autoBudgetType.value
          : this.autoBudgetType,
      autoBudgetPeriod: data.autoBudgetPeriod.present
          ? data.autoBudgetPeriod.value
          : this.autoBudgetPeriod,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Budget(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('active: $active, ')
          ..write('order: $order, ')
          ..write('notes: $notes, ')
          ..write('autoBudgetType: $autoBudgetType, ')
          ..write('autoBudgetPeriod: $autoBudgetPeriod, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    active,
    order,
    notes,
    autoBudgetType,
    autoBudgetPeriod,
    updatedAt,
    syncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Budget &&
          other.id == this.id &&
          other.name == this.name &&
          other.active == this.active &&
          other.order == this.order &&
          other.notes == this.notes &&
          other.autoBudgetType == this.autoBudgetType &&
          other.autoBudgetPeriod == this.autoBudgetPeriod &&
          other.updatedAt == this.updatedAt &&
          other.syncedAt == this.syncedAt);
}

class BudgetsCompanion extends UpdateCompanion<Budget> {
  final Value<String> id;
  final Value<String> name;
  final Value<bool> active;
  final Value<int> order;
  final Value<String?> notes;
  final Value<String?> autoBudgetType;
  final Value<String?> autoBudgetPeriod;
  final Value<String?> updatedAt;
  final Value<DateTime?> syncedAt;
  final Value<int> rowid;
  const BudgetsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.active = const Value.absent(),
    this.order = const Value.absent(),
    this.notes = const Value.absent(),
    this.autoBudgetType = const Value.absent(),
    this.autoBudgetPeriod = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BudgetsCompanion.insert({
    required String id,
    required String name,
    this.active = const Value.absent(),
    this.order = const Value.absent(),
    this.notes = const Value.absent(),
    this.autoBudgetType = const Value.absent(),
    this.autoBudgetPeriod = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name);
  static Insertable<Budget> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<bool>? active,
    Expression<int>? order,
    Expression<String>? notes,
    Expression<String>? autoBudgetType,
    Expression<String>? autoBudgetPeriod,
    Expression<String>? updatedAt,
    Expression<DateTime>? syncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (active != null) 'active': active,
      if (order != null) 'order': order,
      if (notes != null) 'notes': notes,
      if (autoBudgetType != null) 'auto_budget_type': autoBudgetType,
      if (autoBudgetPeriod != null) 'auto_budget_period': autoBudgetPeriod,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BudgetsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<bool>? active,
    Value<int>? order,
    Value<String?>? notes,
    Value<String?>? autoBudgetType,
    Value<String?>? autoBudgetPeriod,
    Value<String?>? updatedAt,
    Value<DateTime?>? syncedAt,
    Value<int>? rowid,
  }) {
    return BudgetsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      active: active ?? this.active,
      order: order ?? this.order,
      notes: notes ?? this.notes,
      autoBudgetType: autoBudgetType ?? this.autoBudgetType,
      autoBudgetPeriod: autoBudgetPeriod ?? this.autoBudgetPeriod,
      updatedAt: updatedAt ?? this.updatedAt,
      syncedAt: syncedAt ?? this.syncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (order.present) {
      map['order'] = Variable<int>(order.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (autoBudgetType.present) {
      map['auto_budget_type'] = Variable<String>(autoBudgetType.value);
    }
    if (autoBudgetPeriod.present) {
      map['auto_budget_period'] = Variable<String>(autoBudgetPeriod.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BudgetsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('active: $active, ')
          ..write('order: $order, ')
          ..write('notes: $notes, ')
          ..write('autoBudgetType: $autoBudgetType, ')
          ..write('autoBudgetPeriod: $autoBudgetPeriod, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BudgetLimitsTable extends BudgetLimits
    with TableInfo<$BudgetLimitsTable, BudgetLimit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BudgetLimitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _budgetIdMeta = const VerificationMeta(
    'budgetId',
  );
  @override
  late final GeneratedColumn<String> budgetId = GeneratedColumn<String>(
    'budget_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startMeta = const VerificationMeta('start');
  @override
  late final GeneratedColumn<DateTime> start = GeneratedColumn<DateTime>(
    'start',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endMeta = const VerificationMeta('end');
  @override
  late final GeneratedColumn<DateTime> end = GeneratedColumn<DateTime>(
    'end',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencySymbolMeta = const VerificationMeta(
    'currencySymbol',
  );
  @override
  late final GeneratedColumn<String> currencySymbol = GeneratedColumn<String>(
    'currency_symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyDecimalPlacesMeta =
      const VerificationMeta('currencyDecimalPlaces');
  @override
  late final GeneratedColumn<int> currencyDecimalPlaces = GeneratedColumn<int>(
    'currency_decimal_places',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pcAmountMinorMeta = const VerificationMeta(
    'pcAmountMinor',
  );
  @override
  late final GeneratedColumn<int> pcAmountMinor = GeneratedColumn<int>(
    'pc_amount_minor',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _primaryCurrencyCodeMeta =
      const VerificationMeta('primaryCurrencyCode');
  @override
  late final GeneratedColumn<String> primaryCurrencyCode =
      GeneratedColumn<String>(
        'primary_currency_code',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _primaryCurrencySymbolMeta =
      const VerificationMeta('primaryCurrencySymbol');
  @override
  late final GeneratedColumn<String> primaryCurrencySymbol =
      GeneratedColumn<String>(
        'primary_currency_symbol',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _primaryCurrencyDecimalPlacesMeta =
      const VerificationMeta('primaryCurrencyDecimalPlaces');
  @override
  late final GeneratedColumn<int> primaryCurrencyDecimalPlaces =
      GeneratedColumn<int>(
        'primary_currency_decimal_places',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _periodMeta = const VerificationMeta('period');
  @override
  late final GeneratedColumn<String> period = GeneratedColumn<String>(
    'period',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    budgetId,
    start,
    end,
    currencyCode,
    currencySymbol,
    currencyDecimalPlaces,
    amountMinor,
    pcAmountMinor,
    primaryCurrencyCode,
    primaryCurrencySymbol,
    primaryCurrencyDecimalPlaces,
    period,
    updatedAt,
    syncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'budget_limits';
  @override
  VerificationContext validateIntegrity(
    Insertable<BudgetLimit> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('budget_id')) {
      context.handle(
        _budgetIdMeta,
        budgetId.isAcceptableOrUnknown(data['budget_id']!, _budgetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_budgetIdMeta);
    }
    if (data.containsKey('start')) {
      context.handle(
        _startMeta,
        start.isAcceptableOrUnknown(data['start']!, _startMeta),
      );
    } else if (isInserting) {
      context.missing(_startMeta);
    }
    if (data.containsKey('end')) {
      context.handle(
        _endMeta,
        end.isAcceptableOrUnknown(data['end']!, _endMeta),
      );
    } else if (isInserting) {
      context.missing(_endMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('currency_symbol')) {
      context.handle(
        _currencySymbolMeta,
        currencySymbol.isAcceptableOrUnknown(
          data['currency_symbol']!,
          _currencySymbolMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencySymbolMeta);
    }
    if (data.containsKey('currency_decimal_places')) {
      context.handle(
        _currencyDecimalPlacesMeta,
        currencyDecimalPlaces.isAcceptableOrUnknown(
          data['currency_decimal_places']!,
          _currencyDecimalPlacesMeta,
        ),
      );
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    if (data.containsKey('pc_amount_minor')) {
      context.handle(
        _pcAmountMinorMeta,
        pcAmountMinor.isAcceptableOrUnknown(
          data['pc_amount_minor']!,
          _pcAmountMinorMeta,
        ),
      );
    }
    if (data.containsKey('primary_currency_code')) {
      context.handle(
        _primaryCurrencyCodeMeta,
        primaryCurrencyCode.isAcceptableOrUnknown(
          data['primary_currency_code']!,
          _primaryCurrencyCodeMeta,
        ),
      );
    }
    if (data.containsKey('primary_currency_symbol')) {
      context.handle(
        _primaryCurrencySymbolMeta,
        primaryCurrencySymbol.isAcceptableOrUnknown(
          data['primary_currency_symbol']!,
          _primaryCurrencySymbolMeta,
        ),
      );
    }
    if (data.containsKey('primary_currency_decimal_places')) {
      context.handle(
        _primaryCurrencyDecimalPlacesMeta,
        primaryCurrencyDecimalPlaces.isAcceptableOrUnknown(
          data['primary_currency_decimal_places']!,
          _primaryCurrencyDecimalPlacesMeta,
        ),
      );
    }
    if (data.containsKey('period')) {
      context.handle(
        _periodMeta,
        period.isAcceptableOrUnknown(data['period']!, _periodMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BudgetLimit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BudgetLimit(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      budgetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}budget_id'],
      )!,
      start: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start'],
      )!,
      end: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      currencySymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_symbol'],
      )!,
      currencyDecimalPlaces: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}currency_decimal_places'],
      )!,
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
      pcAmountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pc_amount_minor'],
      ),
      primaryCurrencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_currency_code'],
      ),
      primaryCurrencySymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_currency_symbol'],
      ),
      primaryCurrencyDecimalPlaces: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}primary_currency_decimal_places'],
      ),
      period: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
    );
  }

  @override
  $BudgetLimitsTable createAlias(String alias) {
    return $BudgetLimitsTable(attachedDatabase, alias);
  }
}

class BudgetLimit extends DataClass implements Insertable<BudgetLimit> {
  final String id;
  final String budgetId;
  final DateTime start;
  final DateTime end;
  final String currencyCode;
  final String currencySymbol;
  final int currencyDecimalPlaces;
  final int amountMinor;
  final int? pcAmountMinor;
  final String? primaryCurrencyCode;
  final String? primaryCurrencySymbol;
  final int? primaryCurrencyDecimalPlaces;
  final String? period;
  final String? updatedAt;
  final DateTime? syncedAt;
  const BudgetLimit({
    required this.id,
    required this.budgetId,
    required this.start,
    required this.end,
    required this.currencyCode,
    required this.currencySymbol,
    required this.currencyDecimalPlaces,
    required this.amountMinor,
    this.pcAmountMinor,
    this.primaryCurrencyCode,
    this.primaryCurrencySymbol,
    this.primaryCurrencyDecimalPlaces,
    this.period,
    this.updatedAt,
    this.syncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['budget_id'] = Variable<String>(budgetId);
    map['start'] = Variable<DateTime>(start);
    map['end'] = Variable<DateTime>(end);
    map['currency_code'] = Variable<String>(currencyCode);
    map['currency_symbol'] = Variable<String>(currencySymbol);
    map['currency_decimal_places'] = Variable<int>(currencyDecimalPlaces);
    map['amount_minor'] = Variable<int>(amountMinor);
    if (!nullToAbsent || pcAmountMinor != null) {
      map['pc_amount_minor'] = Variable<int>(pcAmountMinor);
    }
    if (!nullToAbsent || primaryCurrencyCode != null) {
      map['primary_currency_code'] = Variable<String>(primaryCurrencyCode);
    }
    if (!nullToAbsent || primaryCurrencySymbol != null) {
      map['primary_currency_symbol'] = Variable<String>(primaryCurrencySymbol);
    }
    if (!nullToAbsent || primaryCurrencyDecimalPlaces != null) {
      map['primary_currency_decimal_places'] = Variable<int>(
        primaryCurrencyDecimalPlaces,
      );
    }
    if (!nullToAbsent || period != null) {
      map['period'] = Variable<String>(period);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    return map;
  }

  BudgetLimitsCompanion toCompanion(bool nullToAbsent) {
    return BudgetLimitsCompanion(
      id: Value(id),
      budgetId: Value(budgetId),
      start: Value(start),
      end: Value(end),
      currencyCode: Value(currencyCode),
      currencySymbol: Value(currencySymbol),
      currencyDecimalPlaces: Value(currencyDecimalPlaces),
      amountMinor: Value(amountMinor),
      pcAmountMinor: pcAmountMinor == null && nullToAbsent
          ? const Value.absent()
          : Value(pcAmountMinor),
      primaryCurrencyCode: primaryCurrencyCode == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryCurrencyCode),
      primaryCurrencySymbol: primaryCurrencySymbol == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryCurrencySymbol),
      primaryCurrencyDecimalPlaces:
          primaryCurrencyDecimalPlaces == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryCurrencyDecimalPlaces),
      period: period == null && nullToAbsent
          ? const Value.absent()
          : Value(period),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
    );
  }

  factory BudgetLimit.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BudgetLimit(
      id: serializer.fromJson<String>(json['id']),
      budgetId: serializer.fromJson<String>(json['budgetId']),
      start: serializer.fromJson<DateTime>(json['start']),
      end: serializer.fromJson<DateTime>(json['end']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      currencySymbol: serializer.fromJson<String>(json['currencySymbol']),
      currencyDecimalPlaces: serializer.fromJson<int>(
        json['currencyDecimalPlaces'],
      ),
      amountMinor: serializer.fromJson<int>(json['amountMinor']),
      pcAmountMinor: serializer.fromJson<int?>(json['pcAmountMinor']),
      primaryCurrencyCode: serializer.fromJson<String?>(
        json['primaryCurrencyCode'],
      ),
      primaryCurrencySymbol: serializer.fromJson<String?>(
        json['primaryCurrencySymbol'],
      ),
      primaryCurrencyDecimalPlaces: serializer.fromJson<int?>(
        json['primaryCurrencyDecimalPlaces'],
      ),
      period: serializer.fromJson<String?>(json['period']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'budgetId': serializer.toJson<String>(budgetId),
      'start': serializer.toJson<DateTime>(start),
      'end': serializer.toJson<DateTime>(end),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'currencySymbol': serializer.toJson<String>(currencySymbol),
      'currencyDecimalPlaces': serializer.toJson<int>(currencyDecimalPlaces),
      'amountMinor': serializer.toJson<int>(amountMinor),
      'pcAmountMinor': serializer.toJson<int?>(pcAmountMinor),
      'primaryCurrencyCode': serializer.toJson<String?>(primaryCurrencyCode),
      'primaryCurrencySymbol': serializer.toJson<String?>(
        primaryCurrencySymbol,
      ),
      'primaryCurrencyDecimalPlaces': serializer.toJson<int?>(
        primaryCurrencyDecimalPlaces,
      ),
      'period': serializer.toJson<String?>(period),
      'updatedAt': serializer.toJson<String?>(updatedAt),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
    };
  }

  BudgetLimit copyWith({
    String? id,
    String? budgetId,
    DateTime? start,
    DateTime? end,
    String? currencyCode,
    String? currencySymbol,
    int? currencyDecimalPlaces,
    int? amountMinor,
    Value<int?> pcAmountMinor = const Value.absent(),
    Value<String?> primaryCurrencyCode = const Value.absent(),
    Value<String?> primaryCurrencySymbol = const Value.absent(),
    Value<int?> primaryCurrencyDecimalPlaces = const Value.absent(),
    Value<String?> period = const Value.absent(),
    Value<String?> updatedAt = const Value.absent(),
    Value<DateTime?> syncedAt = const Value.absent(),
  }) => BudgetLimit(
    id: id ?? this.id,
    budgetId: budgetId ?? this.budgetId,
    start: start ?? this.start,
    end: end ?? this.end,
    currencyCode: currencyCode ?? this.currencyCode,
    currencySymbol: currencySymbol ?? this.currencySymbol,
    currencyDecimalPlaces: currencyDecimalPlaces ?? this.currencyDecimalPlaces,
    amountMinor: amountMinor ?? this.amountMinor,
    pcAmountMinor: pcAmountMinor.present
        ? pcAmountMinor.value
        : this.pcAmountMinor,
    primaryCurrencyCode: primaryCurrencyCode.present
        ? primaryCurrencyCode.value
        : this.primaryCurrencyCode,
    primaryCurrencySymbol: primaryCurrencySymbol.present
        ? primaryCurrencySymbol.value
        : this.primaryCurrencySymbol,
    primaryCurrencyDecimalPlaces: primaryCurrencyDecimalPlaces.present
        ? primaryCurrencyDecimalPlaces.value
        : this.primaryCurrencyDecimalPlaces,
    period: period.present ? period.value : this.period,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
  );
  BudgetLimit copyWithCompanion(BudgetLimitsCompanion data) {
    return BudgetLimit(
      id: data.id.present ? data.id.value : this.id,
      budgetId: data.budgetId.present ? data.budgetId.value : this.budgetId,
      start: data.start.present ? data.start.value : this.start,
      end: data.end.present ? data.end.value : this.end,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      currencySymbol: data.currencySymbol.present
          ? data.currencySymbol.value
          : this.currencySymbol,
      currencyDecimalPlaces: data.currencyDecimalPlaces.present
          ? data.currencyDecimalPlaces.value
          : this.currencyDecimalPlaces,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      pcAmountMinor: data.pcAmountMinor.present
          ? data.pcAmountMinor.value
          : this.pcAmountMinor,
      primaryCurrencyCode: data.primaryCurrencyCode.present
          ? data.primaryCurrencyCode.value
          : this.primaryCurrencyCode,
      primaryCurrencySymbol: data.primaryCurrencySymbol.present
          ? data.primaryCurrencySymbol.value
          : this.primaryCurrencySymbol,
      primaryCurrencyDecimalPlaces: data.primaryCurrencyDecimalPlaces.present
          ? data.primaryCurrencyDecimalPlaces.value
          : this.primaryCurrencyDecimalPlaces,
      period: data.period.present ? data.period.value : this.period,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BudgetLimit(')
          ..write('id: $id, ')
          ..write('budgetId: $budgetId, ')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('currencyDecimalPlaces: $currencyDecimalPlaces, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('pcAmountMinor: $pcAmountMinor, ')
          ..write('primaryCurrencyCode: $primaryCurrencyCode, ')
          ..write('primaryCurrencySymbol: $primaryCurrencySymbol, ')
          ..write(
            'primaryCurrencyDecimalPlaces: $primaryCurrencyDecimalPlaces, ',
          )
          ..write('period: $period, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    budgetId,
    start,
    end,
    currencyCode,
    currencySymbol,
    currencyDecimalPlaces,
    amountMinor,
    pcAmountMinor,
    primaryCurrencyCode,
    primaryCurrencySymbol,
    primaryCurrencyDecimalPlaces,
    period,
    updatedAt,
    syncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BudgetLimit &&
          other.id == this.id &&
          other.budgetId == this.budgetId &&
          other.start == this.start &&
          other.end == this.end &&
          other.currencyCode == this.currencyCode &&
          other.currencySymbol == this.currencySymbol &&
          other.currencyDecimalPlaces == this.currencyDecimalPlaces &&
          other.amountMinor == this.amountMinor &&
          other.pcAmountMinor == this.pcAmountMinor &&
          other.primaryCurrencyCode == this.primaryCurrencyCode &&
          other.primaryCurrencySymbol == this.primaryCurrencySymbol &&
          other.primaryCurrencyDecimalPlaces ==
              this.primaryCurrencyDecimalPlaces &&
          other.period == this.period &&
          other.updatedAt == this.updatedAt &&
          other.syncedAt == this.syncedAt);
}

class BudgetLimitsCompanion extends UpdateCompanion<BudgetLimit> {
  final Value<String> id;
  final Value<String> budgetId;
  final Value<DateTime> start;
  final Value<DateTime> end;
  final Value<String> currencyCode;
  final Value<String> currencySymbol;
  final Value<int> currencyDecimalPlaces;
  final Value<int> amountMinor;
  final Value<int?> pcAmountMinor;
  final Value<String?> primaryCurrencyCode;
  final Value<String?> primaryCurrencySymbol;
  final Value<int?> primaryCurrencyDecimalPlaces;
  final Value<String?> period;
  final Value<String?> updatedAt;
  final Value<DateTime?> syncedAt;
  final Value<int> rowid;
  const BudgetLimitsCompanion({
    this.id = const Value.absent(),
    this.budgetId = const Value.absent(),
    this.start = const Value.absent(),
    this.end = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.currencySymbol = const Value.absent(),
    this.currencyDecimalPlaces = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.pcAmountMinor = const Value.absent(),
    this.primaryCurrencyCode = const Value.absent(),
    this.primaryCurrencySymbol = const Value.absent(),
    this.primaryCurrencyDecimalPlaces = const Value.absent(),
    this.period = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BudgetLimitsCompanion.insert({
    required String id,
    required String budgetId,
    required DateTime start,
    required DateTime end,
    required String currencyCode,
    required String currencySymbol,
    this.currencyDecimalPlaces = const Value.absent(),
    required int amountMinor,
    this.pcAmountMinor = const Value.absent(),
    this.primaryCurrencyCode = const Value.absent(),
    this.primaryCurrencySymbol = const Value.absent(),
    this.primaryCurrencyDecimalPlaces = const Value.absent(),
    this.period = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       budgetId = Value(budgetId),
       start = Value(start),
       end = Value(end),
       currencyCode = Value(currencyCode),
       currencySymbol = Value(currencySymbol),
       amountMinor = Value(amountMinor);
  static Insertable<BudgetLimit> custom({
    Expression<String>? id,
    Expression<String>? budgetId,
    Expression<DateTime>? start,
    Expression<DateTime>? end,
    Expression<String>? currencyCode,
    Expression<String>? currencySymbol,
    Expression<int>? currencyDecimalPlaces,
    Expression<int>? amountMinor,
    Expression<int>? pcAmountMinor,
    Expression<String>? primaryCurrencyCode,
    Expression<String>? primaryCurrencySymbol,
    Expression<int>? primaryCurrencyDecimalPlaces,
    Expression<String>? period,
    Expression<String>? updatedAt,
    Expression<DateTime>? syncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (budgetId != null) 'budget_id': budgetId,
      if (start != null) 'start': start,
      if (end != null) 'end': end,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (currencySymbol != null) 'currency_symbol': currencySymbol,
      if (currencyDecimalPlaces != null)
        'currency_decimal_places': currencyDecimalPlaces,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (pcAmountMinor != null) 'pc_amount_minor': pcAmountMinor,
      if (primaryCurrencyCode != null)
        'primary_currency_code': primaryCurrencyCode,
      if (primaryCurrencySymbol != null)
        'primary_currency_symbol': primaryCurrencySymbol,
      if (primaryCurrencyDecimalPlaces != null)
        'primary_currency_decimal_places': primaryCurrencyDecimalPlaces,
      if (period != null) 'period': period,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BudgetLimitsCompanion copyWith({
    Value<String>? id,
    Value<String>? budgetId,
    Value<DateTime>? start,
    Value<DateTime>? end,
    Value<String>? currencyCode,
    Value<String>? currencySymbol,
    Value<int>? currencyDecimalPlaces,
    Value<int>? amountMinor,
    Value<int?>? pcAmountMinor,
    Value<String?>? primaryCurrencyCode,
    Value<String?>? primaryCurrencySymbol,
    Value<int?>? primaryCurrencyDecimalPlaces,
    Value<String?>? period,
    Value<String?>? updatedAt,
    Value<DateTime?>? syncedAt,
    Value<int>? rowid,
  }) {
    return BudgetLimitsCompanion(
      id: id ?? this.id,
      budgetId: budgetId ?? this.budgetId,
      start: start ?? this.start,
      end: end ?? this.end,
      currencyCode: currencyCode ?? this.currencyCode,
      currencySymbol: currencySymbol ?? this.currencySymbol,
      currencyDecimalPlaces:
          currencyDecimalPlaces ?? this.currencyDecimalPlaces,
      amountMinor: amountMinor ?? this.amountMinor,
      pcAmountMinor: pcAmountMinor ?? this.pcAmountMinor,
      primaryCurrencyCode: primaryCurrencyCode ?? this.primaryCurrencyCode,
      primaryCurrencySymbol:
          primaryCurrencySymbol ?? this.primaryCurrencySymbol,
      primaryCurrencyDecimalPlaces:
          primaryCurrencyDecimalPlaces ?? this.primaryCurrencyDecimalPlaces,
      period: period ?? this.period,
      updatedAt: updatedAt ?? this.updatedAt,
      syncedAt: syncedAt ?? this.syncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (budgetId.present) {
      map['budget_id'] = Variable<String>(budgetId.value);
    }
    if (start.present) {
      map['start'] = Variable<DateTime>(start.value);
    }
    if (end.present) {
      map['end'] = Variable<DateTime>(end.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (currencySymbol.present) {
      map['currency_symbol'] = Variable<String>(currencySymbol.value);
    }
    if (currencyDecimalPlaces.present) {
      map['currency_decimal_places'] = Variable<int>(
        currencyDecimalPlaces.value,
      );
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (pcAmountMinor.present) {
      map['pc_amount_minor'] = Variable<int>(pcAmountMinor.value);
    }
    if (primaryCurrencyCode.present) {
      map['primary_currency_code'] = Variable<String>(
        primaryCurrencyCode.value,
      );
    }
    if (primaryCurrencySymbol.present) {
      map['primary_currency_symbol'] = Variable<String>(
        primaryCurrencySymbol.value,
      );
    }
    if (primaryCurrencyDecimalPlaces.present) {
      map['primary_currency_decimal_places'] = Variable<int>(
        primaryCurrencyDecimalPlaces.value,
      );
    }
    if (period.present) {
      map['period'] = Variable<String>(period.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BudgetLimitsCompanion(')
          ..write('id: $id, ')
          ..write('budgetId: $budgetId, ')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('currencyDecimalPlaces: $currencyDecimalPlaces, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('pcAmountMinor: $pcAmountMinor, ')
          ..write('primaryCurrencyCode: $primaryCurrencyCode, ')
          ..write('primaryCurrencySymbol: $primaryCurrencySymbol, ')
          ..write(
            'primaryCurrencyDecimalPlaces: $primaryCurrencyDecimalPlaces, ',
          )
          ..write('period: $period, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BillsTable extends Bills with TableInfo<$BillsTable, Bill> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BillsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencySymbolMeta = const VerificationMeta(
    'currencySymbol',
  );
  @override
  late final GeneratedColumn<String> currencySymbol = GeneratedColumn<String>(
    'currency_symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyDecimalPlacesMeta =
      const VerificationMeta('currencyDecimalPlaces');
  @override
  late final GeneratedColumn<int> currencyDecimalPlaces = GeneratedColumn<int>(
    'currency_decimal_places',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _amountMinMinorMeta = const VerificationMeta(
    'amountMinMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinMinor = GeneratedColumn<int>(
    'amount_min_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _amountMaxMinorMeta = const VerificationMeta(
    'amountMaxMinor',
  );
  @override
  late final GeneratedColumn<int> amountMaxMinor = GeneratedColumn<int>(
    'amount_max_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _amountAvgMinorMeta = const VerificationMeta(
    'amountAvgMinor',
  );
  @override
  late final GeneratedColumn<int> amountAvgMinor = GeneratedColumn<int>(
    'amount_avg_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _repeatFreqMeta = const VerificationMeta(
    'repeatFreq',
  );
  @override
  late final GeneratedColumn<String> repeatFreq = GeneratedColumn<String>(
    'repeat_freq',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('monthly'),
  );
  static const VerificationMeta _nextExpectedMatchMeta = const VerificationMeta(
    'nextExpectedMatch',
  );
  @override
  late final GeneratedColumn<DateTime> nextExpectedMatch =
      GeneratedColumn<DateTime>(
        'next_expected_match',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _paidDatesJsonMeta = const VerificationMeta(
    'paidDatesJson',
  );
  @override
  late final GeneratedColumn<String> paidDatesJson = GeneratedColumn<String>(
    'paid_dates_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _payDatesJsonMeta = const VerificationMeta(
    'payDatesJson',
  );
  @override
  late final GeneratedColumn<String> payDatesJson = GeneratedColumn<String>(
    'pay_dates_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _orderMeta = const VerificationMeta('order');
  @override
  late final GeneratedColumn<int> order = GeneratedColumn<int>(
    'order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    active,
    currencyCode,
    currencySymbol,
    currencyDecimalPlaces,
    amountMinMinor,
    amountMaxMinor,
    amountAvgMinor,
    repeatFreq,
    nextExpectedMatch,
    paidDatesJson,
    payDatesJson,
    order,
    notes,
    updatedAt,
    syncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bills';
  @override
  VerificationContext validateIntegrity(
    Insertable<Bill> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('currency_symbol')) {
      context.handle(
        _currencySymbolMeta,
        currencySymbol.isAcceptableOrUnknown(
          data['currency_symbol']!,
          _currencySymbolMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencySymbolMeta);
    }
    if (data.containsKey('currency_decimal_places')) {
      context.handle(
        _currencyDecimalPlacesMeta,
        currencyDecimalPlaces.isAcceptableOrUnknown(
          data['currency_decimal_places']!,
          _currencyDecimalPlacesMeta,
        ),
      );
    }
    if (data.containsKey('amount_min_minor')) {
      context.handle(
        _amountMinMinorMeta,
        amountMinMinor.isAcceptableOrUnknown(
          data['amount_min_minor']!,
          _amountMinMinorMeta,
        ),
      );
    }
    if (data.containsKey('amount_max_minor')) {
      context.handle(
        _amountMaxMinorMeta,
        amountMaxMinor.isAcceptableOrUnknown(
          data['amount_max_minor']!,
          _amountMaxMinorMeta,
        ),
      );
    }
    if (data.containsKey('amount_avg_minor')) {
      context.handle(
        _amountAvgMinorMeta,
        amountAvgMinor.isAcceptableOrUnknown(
          data['amount_avg_minor']!,
          _amountAvgMinorMeta,
        ),
      );
    }
    if (data.containsKey('repeat_freq')) {
      context.handle(
        _repeatFreqMeta,
        repeatFreq.isAcceptableOrUnknown(data['repeat_freq']!, _repeatFreqMeta),
      );
    }
    if (data.containsKey('next_expected_match')) {
      context.handle(
        _nextExpectedMatchMeta,
        nextExpectedMatch.isAcceptableOrUnknown(
          data['next_expected_match']!,
          _nextExpectedMatchMeta,
        ),
      );
    }
    if (data.containsKey('paid_dates_json')) {
      context.handle(
        _paidDatesJsonMeta,
        paidDatesJson.isAcceptableOrUnknown(
          data['paid_dates_json']!,
          _paidDatesJsonMeta,
        ),
      );
    }
    if (data.containsKey('pay_dates_json')) {
      context.handle(
        _payDatesJsonMeta,
        payDatesJson.isAcceptableOrUnknown(
          data['pay_dates_json']!,
          _payDatesJsonMeta,
        ),
      );
    }
    if (data.containsKey('order')) {
      context.handle(
        _orderMeta,
        order.isAcceptableOrUnknown(data['order']!, _orderMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Bill map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Bill(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      currencySymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_symbol'],
      )!,
      currencyDecimalPlaces: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}currency_decimal_places'],
      )!,
      amountMinMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_min_minor'],
      )!,
      amountMaxMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_max_minor'],
      )!,
      amountAvgMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_avg_minor'],
      )!,
      repeatFreq: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}repeat_freq'],
      )!,
      nextExpectedMatch: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_expected_match'],
      ),
      paidDatesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}paid_dates_json'],
      ),
      payDatesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pay_dates_json'],
      ),
      order: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
    );
  }

  @override
  $BillsTable createAlias(String alias) {
    return $BillsTable(attachedDatabase, alias);
  }
}

class Bill extends DataClass implements Insertable<Bill> {
  final String id;
  final String name;
  final bool active;
  final String currencyCode;
  final String currencySymbol;
  final int currencyDecimalPlaces;
  final int amountMinMinor;
  final int amountMaxMinor;
  final int amountAvgMinor;
  final String repeatFreq;
  final DateTime? nextExpectedMatch;
  final String? paidDatesJson;
  final String? payDatesJson;
  final int order;
  final String? notes;
  final String? updatedAt;
  final DateTime? syncedAt;
  const Bill({
    required this.id,
    required this.name,
    required this.active,
    required this.currencyCode,
    required this.currencySymbol,
    required this.currencyDecimalPlaces,
    required this.amountMinMinor,
    required this.amountMaxMinor,
    required this.amountAvgMinor,
    required this.repeatFreq,
    this.nextExpectedMatch,
    this.paidDatesJson,
    this.payDatesJson,
    required this.order,
    this.notes,
    this.updatedAt,
    this.syncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['active'] = Variable<bool>(active);
    map['currency_code'] = Variable<String>(currencyCode);
    map['currency_symbol'] = Variable<String>(currencySymbol);
    map['currency_decimal_places'] = Variable<int>(currencyDecimalPlaces);
    map['amount_min_minor'] = Variable<int>(amountMinMinor);
    map['amount_max_minor'] = Variable<int>(amountMaxMinor);
    map['amount_avg_minor'] = Variable<int>(amountAvgMinor);
    map['repeat_freq'] = Variable<String>(repeatFreq);
    if (!nullToAbsent || nextExpectedMatch != null) {
      map['next_expected_match'] = Variable<DateTime>(nextExpectedMatch);
    }
    if (!nullToAbsent || paidDatesJson != null) {
      map['paid_dates_json'] = Variable<String>(paidDatesJson);
    }
    if (!nullToAbsent || payDatesJson != null) {
      map['pay_dates_json'] = Variable<String>(payDatesJson);
    }
    map['order'] = Variable<int>(order);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    return map;
  }

  BillsCompanion toCompanion(bool nullToAbsent) {
    return BillsCompanion(
      id: Value(id),
      name: Value(name),
      active: Value(active),
      currencyCode: Value(currencyCode),
      currencySymbol: Value(currencySymbol),
      currencyDecimalPlaces: Value(currencyDecimalPlaces),
      amountMinMinor: Value(amountMinMinor),
      amountMaxMinor: Value(amountMaxMinor),
      amountAvgMinor: Value(amountAvgMinor),
      repeatFreq: Value(repeatFreq),
      nextExpectedMatch: nextExpectedMatch == null && nullToAbsent
          ? const Value.absent()
          : Value(nextExpectedMatch),
      paidDatesJson: paidDatesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(paidDatesJson),
      payDatesJson: payDatesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(payDatesJson),
      order: Value(order),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
    );
  }

  factory Bill.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Bill(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      active: serializer.fromJson<bool>(json['active']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      currencySymbol: serializer.fromJson<String>(json['currencySymbol']),
      currencyDecimalPlaces: serializer.fromJson<int>(
        json['currencyDecimalPlaces'],
      ),
      amountMinMinor: serializer.fromJson<int>(json['amountMinMinor']),
      amountMaxMinor: serializer.fromJson<int>(json['amountMaxMinor']),
      amountAvgMinor: serializer.fromJson<int>(json['amountAvgMinor']),
      repeatFreq: serializer.fromJson<String>(json['repeatFreq']),
      nextExpectedMatch: serializer.fromJson<DateTime?>(
        json['nextExpectedMatch'],
      ),
      paidDatesJson: serializer.fromJson<String?>(json['paidDatesJson']),
      payDatesJson: serializer.fromJson<String?>(json['payDatesJson']),
      order: serializer.fromJson<int>(json['order']),
      notes: serializer.fromJson<String?>(json['notes']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'active': serializer.toJson<bool>(active),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'currencySymbol': serializer.toJson<String>(currencySymbol),
      'currencyDecimalPlaces': serializer.toJson<int>(currencyDecimalPlaces),
      'amountMinMinor': serializer.toJson<int>(amountMinMinor),
      'amountMaxMinor': serializer.toJson<int>(amountMaxMinor),
      'amountAvgMinor': serializer.toJson<int>(amountAvgMinor),
      'repeatFreq': serializer.toJson<String>(repeatFreq),
      'nextExpectedMatch': serializer.toJson<DateTime?>(nextExpectedMatch),
      'paidDatesJson': serializer.toJson<String?>(paidDatesJson),
      'payDatesJson': serializer.toJson<String?>(payDatesJson),
      'order': serializer.toJson<int>(order),
      'notes': serializer.toJson<String?>(notes),
      'updatedAt': serializer.toJson<String?>(updatedAt),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
    };
  }

  Bill copyWith({
    String? id,
    String? name,
    bool? active,
    String? currencyCode,
    String? currencySymbol,
    int? currencyDecimalPlaces,
    int? amountMinMinor,
    int? amountMaxMinor,
    int? amountAvgMinor,
    String? repeatFreq,
    Value<DateTime?> nextExpectedMatch = const Value.absent(),
    Value<String?> paidDatesJson = const Value.absent(),
    Value<String?> payDatesJson = const Value.absent(),
    int? order,
    Value<String?> notes = const Value.absent(),
    Value<String?> updatedAt = const Value.absent(),
    Value<DateTime?> syncedAt = const Value.absent(),
  }) => Bill(
    id: id ?? this.id,
    name: name ?? this.name,
    active: active ?? this.active,
    currencyCode: currencyCode ?? this.currencyCode,
    currencySymbol: currencySymbol ?? this.currencySymbol,
    currencyDecimalPlaces: currencyDecimalPlaces ?? this.currencyDecimalPlaces,
    amountMinMinor: amountMinMinor ?? this.amountMinMinor,
    amountMaxMinor: amountMaxMinor ?? this.amountMaxMinor,
    amountAvgMinor: amountAvgMinor ?? this.amountAvgMinor,
    repeatFreq: repeatFreq ?? this.repeatFreq,
    nextExpectedMatch: nextExpectedMatch.present
        ? nextExpectedMatch.value
        : this.nextExpectedMatch,
    paidDatesJson: paidDatesJson.present
        ? paidDatesJson.value
        : this.paidDatesJson,
    payDatesJson: payDatesJson.present ? payDatesJson.value : this.payDatesJson,
    order: order ?? this.order,
    notes: notes.present ? notes.value : this.notes,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
  );
  Bill copyWithCompanion(BillsCompanion data) {
    return Bill(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      active: data.active.present ? data.active.value : this.active,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      currencySymbol: data.currencySymbol.present
          ? data.currencySymbol.value
          : this.currencySymbol,
      currencyDecimalPlaces: data.currencyDecimalPlaces.present
          ? data.currencyDecimalPlaces.value
          : this.currencyDecimalPlaces,
      amountMinMinor: data.amountMinMinor.present
          ? data.amountMinMinor.value
          : this.amountMinMinor,
      amountMaxMinor: data.amountMaxMinor.present
          ? data.amountMaxMinor.value
          : this.amountMaxMinor,
      amountAvgMinor: data.amountAvgMinor.present
          ? data.amountAvgMinor.value
          : this.amountAvgMinor,
      repeatFreq: data.repeatFreq.present
          ? data.repeatFreq.value
          : this.repeatFreq,
      nextExpectedMatch: data.nextExpectedMatch.present
          ? data.nextExpectedMatch.value
          : this.nextExpectedMatch,
      paidDatesJson: data.paidDatesJson.present
          ? data.paidDatesJson.value
          : this.paidDatesJson,
      payDatesJson: data.payDatesJson.present
          ? data.payDatesJson.value
          : this.payDatesJson,
      order: data.order.present ? data.order.value : this.order,
      notes: data.notes.present ? data.notes.value : this.notes,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Bill(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('active: $active, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('currencyDecimalPlaces: $currencyDecimalPlaces, ')
          ..write('amountMinMinor: $amountMinMinor, ')
          ..write('amountMaxMinor: $amountMaxMinor, ')
          ..write('amountAvgMinor: $amountAvgMinor, ')
          ..write('repeatFreq: $repeatFreq, ')
          ..write('nextExpectedMatch: $nextExpectedMatch, ')
          ..write('paidDatesJson: $paidDatesJson, ')
          ..write('payDatesJson: $payDatesJson, ')
          ..write('order: $order, ')
          ..write('notes: $notes, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    active,
    currencyCode,
    currencySymbol,
    currencyDecimalPlaces,
    amountMinMinor,
    amountMaxMinor,
    amountAvgMinor,
    repeatFreq,
    nextExpectedMatch,
    paidDatesJson,
    payDatesJson,
    order,
    notes,
    updatedAt,
    syncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Bill &&
          other.id == this.id &&
          other.name == this.name &&
          other.active == this.active &&
          other.currencyCode == this.currencyCode &&
          other.currencySymbol == this.currencySymbol &&
          other.currencyDecimalPlaces == this.currencyDecimalPlaces &&
          other.amountMinMinor == this.amountMinMinor &&
          other.amountMaxMinor == this.amountMaxMinor &&
          other.amountAvgMinor == this.amountAvgMinor &&
          other.repeatFreq == this.repeatFreq &&
          other.nextExpectedMatch == this.nextExpectedMatch &&
          other.paidDatesJson == this.paidDatesJson &&
          other.payDatesJson == this.payDatesJson &&
          other.order == this.order &&
          other.notes == this.notes &&
          other.updatedAt == this.updatedAt &&
          other.syncedAt == this.syncedAt);
}

class BillsCompanion extends UpdateCompanion<Bill> {
  final Value<String> id;
  final Value<String> name;
  final Value<bool> active;
  final Value<String> currencyCode;
  final Value<String> currencySymbol;
  final Value<int> currencyDecimalPlaces;
  final Value<int> amountMinMinor;
  final Value<int> amountMaxMinor;
  final Value<int> amountAvgMinor;
  final Value<String> repeatFreq;
  final Value<DateTime?> nextExpectedMatch;
  final Value<String?> paidDatesJson;
  final Value<String?> payDatesJson;
  final Value<int> order;
  final Value<String?> notes;
  final Value<String?> updatedAt;
  final Value<DateTime?> syncedAt;
  final Value<int> rowid;
  const BillsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.active = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.currencySymbol = const Value.absent(),
    this.currencyDecimalPlaces = const Value.absent(),
    this.amountMinMinor = const Value.absent(),
    this.amountMaxMinor = const Value.absent(),
    this.amountAvgMinor = const Value.absent(),
    this.repeatFreq = const Value.absent(),
    this.nextExpectedMatch = const Value.absent(),
    this.paidDatesJson = const Value.absent(),
    this.payDatesJson = const Value.absent(),
    this.order = const Value.absent(),
    this.notes = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BillsCompanion.insert({
    required String id,
    required String name,
    this.active = const Value.absent(),
    required String currencyCode,
    required String currencySymbol,
    this.currencyDecimalPlaces = const Value.absent(),
    this.amountMinMinor = const Value.absent(),
    this.amountMaxMinor = const Value.absent(),
    this.amountAvgMinor = const Value.absent(),
    this.repeatFreq = const Value.absent(),
    this.nextExpectedMatch = const Value.absent(),
    this.paidDatesJson = const Value.absent(),
    this.payDatesJson = const Value.absent(),
    this.order = const Value.absent(),
    this.notes = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       currencyCode = Value(currencyCode),
       currencySymbol = Value(currencySymbol);
  static Insertable<Bill> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<bool>? active,
    Expression<String>? currencyCode,
    Expression<String>? currencySymbol,
    Expression<int>? currencyDecimalPlaces,
    Expression<int>? amountMinMinor,
    Expression<int>? amountMaxMinor,
    Expression<int>? amountAvgMinor,
    Expression<String>? repeatFreq,
    Expression<DateTime>? nextExpectedMatch,
    Expression<String>? paidDatesJson,
    Expression<String>? payDatesJson,
    Expression<int>? order,
    Expression<String>? notes,
    Expression<String>? updatedAt,
    Expression<DateTime>? syncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (active != null) 'active': active,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (currencySymbol != null) 'currency_symbol': currencySymbol,
      if (currencyDecimalPlaces != null)
        'currency_decimal_places': currencyDecimalPlaces,
      if (amountMinMinor != null) 'amount_min_minor': amountMinMinor,
      if (amountMaxMinor != null) 'amount_max_minor': amountMaxMinor,
      if (amountAvgMinor != null) 'amount_avg_minor': amountAvgMinor,
      if (repeatFreq != null) 'repeat_freq': repeatFreq,
      if (nextExpectedMatch != null) 'next_expected_match': nextExpectedMatch,
      if (paidDatesJson != null) 'paid_dates_json': paidDatesJson,
      if (payDatesJson != null) 'pay_dates_json': payDatesJson,
      if (order != null) 'order': order,
      if (notes != null) 'notes': notes,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BillsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<bool>? active,
    Value<String>? currencyCode,
    Value<String>? currencySymbol,
    Value<int>? currencyDecimalPlaces,
    Value<int>? amountMinMinor,
    Value<int>? amountMaxMinor,
    Value<int>? amountAvgMinor,
    Value<String>? repeatFreq,
    Value<DateTime?>? nextExpectedMatch,
    Value<String?>? paidDatesJson,
    Value<String?>? payDatesJson,
    Value<int>? order,
    Value<String?>? notes,
    Value<String?>? updatedAt,
    Value<DateTime?>? syncedAt,
    Value<int>? rowid,
  }) {
    return BillsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      active: active ?? this.active,
      currencyCode: currencyCode ?? this.currencyCode,
      currencySymbol: currencySymbol ?? this.currencySymbol,
      currencyDecimalPlaces:
          currencyDecimalPlaces ?? this.currencyDecimalPlaces,
      amountMinMinor: amountMinMinor ?? this.amountMinMinor,
      amountMaxMinor: amountMaxMinor ?? this.amountMaxMinor,
      amountAvgMinor: amountAvgMinor ?? this.amountAvgMinor,
      repeatFreq: repeatFreq ?? this.repeatFreq,
      nextExpectedMatch: nextExpectedMatch ?? this.nextExpectedMatch,
      paidDatesJson: paidDatesJson ?? this.paidDatesJson,
      payDatesJson: payDatesJson ?? this.payDatesJson,
      order: order ?? this.order,
      notes: notes ?? this.notes,
      updatedAt: updatedAt ?? this.updatedAt,
      syncedAt: syncedAt ?? this.syncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (currencySymbol.present) {
      map['currency_symbol'] = Variable<String>(currencySymbol.value);
    }
    if (currencyDecimalPlaces.present) {
      map['currency_decimal_places'] = Variable<int>(
        currencyDecimalPlaces.value,
      );
    }
    if (amountMinMinor.present) {
      map['amount_min_minor'] = Variable<int>(amountMinMinor.value);
    }
    if (amountMaxMinor.present) {
      map['amount_max_minor'] = Variable<int>(amountMaxMinor.value);
    }
    if (amountAvgMinor.present) {
      map['amount_avg_minor'] = Variable<int>(amountAvgMinor.value);
    }
    if (repeatFreq.present) {
      map['repeat_freq'] = Variable<String>(repeatFreq.value);
    }
    if (nextExpectedMatch.present) {
      map['next_expected_match'] = Variable<DateTime>(nextExpectedMatch.value);
    }
    if (paidDatesJson.present) {
      map['paid_dates_json'] = Variable<String>(paidDatesJson.value);
    }
    if (payDatesJson.present) {
      map['pay_dates_json'] = Variable<String>(payDatesJson.value);
    }
    if (order.present) {
      map['order'] = Variable<int>(order.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BillsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('active: $active, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('currencyDecimalPlaces: $currencyDecimalPlaces, ')
          ..write('amountMinMinor: $amountMinMinor, ')
          ..write('amountMaxMinor: $amountMaxMinor, ')
          ..write('amountAvgMinor: $amountAvgMinor, ')
          ..write('repeatFreq: $repeatFreq, ')
          ..write('nextExpectedMatch: $nextExpectedMatch, ')
          ..write('paidDatesJson: $paidDatesJson, ')
          ..write('payDatesJson: $payDatesJson, ')
          ..write('order: $order, ')
          ..write('notes: $notes, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PiggyBanksTable extends PiggyBanks
    with TableInfo<$PiggyBanksTable, PiggyBank> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PiggyBanksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accountNameMeta = const VerificationMeta(
    'accountName',
  );
  @override
  late final GeneratedColumn<String> accountName = GeneratedColumn<String>(
    'account_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencySymbolMeta = const VerificationMeta(
    'currencySymbol',
  );
  @override
  late final GeneratedColumn<String> currencySymbol = GeneratedColumn<String>(
    'currency_symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyDecimalPlacesMeta =
      const VerificationMeta('currencyDecimalPlaces');
  @override
  late final GeneratedColumn<int> currencyDecimalPlaces = GeneratedColumn<int>(
    'currency_decimal_places',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _targetAmountMinorMeta = const VerificationMeta(
    'targetAmountMinor',
  );
  @override
  late final GeneratedColumn<int> targetAmountMinor = GeneratedColumn<int>(
    'target_amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _currentAmountMinorMeta =
      const VerificationMeta('currentAmountMinor');
  @override
  late final GeneratedColumn<int> currentAmountMinor = GeneratedColumn<int>(
    'current_amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _leftToSaveMinorMeta = const VerificationMeta(
    'leftToSaveMinor',
  );
  @override
  late final GeneratedColumn<int> leftToSaveMinor = GeneratedColumn<int>(
    'left_to_save_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _percentageMeta = const VerificationMeta(
    'percentage',
  );
  @override
  late final GeneratedColumn<int> percentage = GeneratedColumn<int>(
    'percentage',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _orderMeta = const VerificationMeta('order');
  @override
  late final GeneratedColumn<int> order = GeneratedColumn<int>(
    'order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    accountId,
    accountName,
    currencyCode,
    currencySymbol,
    currencyDecimalPlaces,
    targetAmountMinor,
    currentAmountMinor,
    leftToSaveMinor,
    percentage,
    active,
    order,
    notes,
    updatedAt,
    syncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'piggy_banks';
  @override
  VerificationContext validateIntegrity(
    Insertable<PiggyBank> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('account_name')) {
      context.handle(
        _accountNameMeta,
        accountName.isAcceptableOrUnknown(
          data['account_name']!,
          _accountNameMeta,
        ),
      );
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('currency_symbol')) {
      context.handle(
        _currencySymbolMeta,
        currencySymbol.isAcceptableOrUnknown(
          data['currency_symbol']!,
          _currencySymbolMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencySymbolMeta);
    }
    if (data.containsKey('currency_decimal_places')) {
      context.handle(
        _currencyDecimalPlacesMeta,
        currencyDecimalPlaces.isAcceptableOrUnknown(
          data['currency_decimal_places']!,
          _currencyDecimalPlacesMeta,
        ),
      );
    }
    if (data.containsKey('target_amount_minor')) {
      context.handle(
        _targetAmountMinorMeta,
        targetAmountMinor.isAcceptableOrUnknown(
          data['target_amount_minor']!,
          _targetAmountMinorMeta,
        ),
      );
    }
    if (data.containsKey('current_amount_minor')) {
      context.handle(
        _currentAmountMinorMeta,
        currentAmountMinor.isAcceptableOrUnknown(
          data['current_amount_minor']!,
          _currentAmountMinorMeta,
        ),
      );
    }
    if (data.containsKey('left_to_save_minor')) {
      context.handle(
        _leftToSaveMinorMeta,
        leftToSaveMinor.isAcceptableOrUnknown(
          data['left_to_save_minor']!,
          _leftToSaveMinorMeta,
        ),
      );
    }
    if (data.containsKey('percentage')) {
      context.handle(
        _percentageMeta,
        percentage.isAcceptableOrUnknown(data['percentage']!, _percentageMeta),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    if (data.containsKey('order')) {
      context.handle(
        _orderMeta,
        order.isAcceptableOrUnknown(data['order']!, _orderMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PiggyBank map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PiggyBank(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      ),
      accountName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_name'],
      ),
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      currencySymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_symbol'],
      )!,
      currencyDecimalPlaces: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}currency_decimal_places'],
      )!,
      targetAmountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_amount_minor'],
      )!,
      currentAmountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_amount_minor'],
      )!,
      leftToSaveMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}left_to_save_minor'],
      )!,
      percentage: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}percentage'],
      ),
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      order: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
    );
  }

  @override
  $PiggyBanksTable createAlias(String alias) {
    return $PiggyBanksTable(attachedDatabase, alias);
  }
}

class PiggyBank extends DataClass implements Insertable<PiggyBank> {
  final String id;
  final String name;
  final String? accountId;
  final String? accountName;
  final String currencyCode;
  final String currencySymbol;
  final int currencyDecimalPlaces;
  final int targetAmountMinor;
  final int currentAmountMinor;
  final int leftToSaveMinor;
  final int? percentage;
  final bool active;
  final int order;
  final String? notes;
  final String? updatedAt;
  final DateTime? syncedAt;
  const PiggyBank({
    required this.id,
    required this.name,
    this.accountId,
    this.accountName,
    required this.currencyCode,
    required this.currencySymbol,
    required this.currencyDecimalPlaces,
    required this.targetAmountMinor,
    required this.currentAmountMinor,
    required this.leftToSaveMinor,
    this.percentage,
    required this.active,
    required this.order,
    this.notes,
    this.updatedAt,
    this.syncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || accountId != null) {
      map['account_id'] = Variable<String>(accountId);
    }
    if (!nullToAbsent || accountName != null) {
      map['account_name'] = Variable<String>(accountName);
    }
    map['currency_code'] = Variable<String>(currencyCode);
    map['currency_symbol'] = Variable<String>(currencySymbol);
    map['currency_decimal_places'] = Variable<int>(currencyDecimalPlaces);
    map['target_amount_minor'] = Variable<int>(targetAmountMinor);
    map['current_amount_minor'] = Variable<int>(currentAmountMinor);
    map['left_to_save_minor'] = Variable<int>(leftToSaveMinor);
    if (!nullToAbsent || percentage != null) {
      map['percentage'] = Variable<int>(percentage);
    }
    map['active'] = Variable<bool>(active);
    map['order'] = Variable<int>(order);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    return map;
  }

  PiggyBanksCompanion toCompanion(bool nullToAbsent) {
    return PiggyBanksCompanion(
      id: Value(id),
      name: Value(name),
      accountId: accountId == null && nullToAbsent
          ? const Value.absent()
          : Value(accountId),
      accountName: accountName == null && nullToAbsent
          ? const Value.absent()
          : Value(accountName),
      currencyCode: Value(currencyCode),
      currencySymbol: Value(currencySymbol),
      currencyDecimalPlaces: Value(currencyDecimalPlaces),
      targetAmountMinor: Value(targetAmountMinor),
      currentAmountMinor: Value(currentAmountMinor),
      leftToSaveMinor: Value(leftToSaveMinor),
      percentage: percentage == null && nullToAbsent
          ? const Value.absent()
          : Value(percentage),
      active: Value(active),
      order: Value(order),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
    );
  }

  factory PiggyBank.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PiggyBank(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      accountId: serializer.fromJson<String?>(json['accountId']),
      accountName: serializer.fromJson<String?>(json['accountName']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      currencySymbol: serializer.fromJson<String>(json['currencySymbol']),
      currencyDecimalPlaces: serializer.fromJson<int>(
        json['currencyDecimalPlaces'],
      ),
      targetAmountMinor: serializer.fromJson<int>(json['targetAmountMinor']),
      currentAmountMinor: serializer.fromJson<int>(json['currentAmountMinor']),
      leftToSaveMinor: serializer.fromJson<int>(json['leftToSaveMinor']),
      percentage: serializer.fromJson<int?>(json['percentage']),
      active: serializer.fromJson<bool>(json['active']),
      order: serializer.fromJson<int>(json['order']),
      notes: serializer.fromJson<String?>(json['notes']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'accountId': serializer.toJson<String?>(accountId),
      'accountName': serializer.toJson<String?>(accountName),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'currencySymbol': serializer.toJson<String>(currencySymbol),
      'currencyDecimalPlaces': serializer.toJson<int>(currencyDecimalPlaces),
      'targetAmountMinor': serializer.toJson<int>(targetAmountMinor),
      'currentAmountMinor': serializer.toJson<int>(currentAmountMinor),
      'leftToSaveMinor': serializer.toJson<int>(leftToSaveMinor),
      'percentage': serializer.toJson<int?>(percentage),
      'active': serializer.toJson<bool>(active),
      'order': serializer.toJson<int>(order),
      'notes': serializer.toJson<String?>(notes),
      'updatedAt': serializer.toJson<String?>(updatedAt),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
    };
  }

  PiggyBank copyWith({
    String? id,
    String? name,
    Value<String?> accountId = const Value.absent(),
    Value<String?> accountName = const Value.absent(),
    String? currencyCode,
    String? currencySymbol,
    int? currencyDecimalPlaces,
    int? targetAmountMinor,
    int? currentAmountMinor,
    int? leftToSaveMinor,
    Value<int?> percentage = const Value.absent(),
    bool? active,
    int? order,
    Value<String?> notes = const Value.absent(),
    Value<String?> updatedAt = const Value.absent(),
    Value<DateTime?> syncedAt = const Value.absent(),
  }) => PiggyBank(
    id: id ?? this.id,
    name: name ?? this.name,
    accountId: accountId.present ? accountId.value : this.accountId,
    accountName: accountName.present ? accountName.value : this.accountName,
    currencyCode: currencyCode ?? this.currencyCode,
    currencySymbol: currencySymbol ?? this.currencySymbol,
    currencyDecimalPlaces: currencyDecimalPlaces ?? this.currencyDecimalPlaces,
    targetAmountMinor: targetAmountMinor ?? this.targetAmountMinor,
    currentAmountMinor: currentAmountMinor ?? this.currentAmountMinor,
    leftToSaveMinor: leftToSaveMinor ?? this.leftToSaveMinor,
    percentage: percentage.present ? percentage.value : this.percentage,
    active: active ?? this.active,
    order: order ?? this.order,
    notes: notes.present ? notes.value : this.notes,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
  );
  PiggyBank copyWithCompanion(PiggyBanksCompanion data) {
    return PiggyBank(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      accountName: data.accountName.present
          ? data.accountName.value
          : this.accountName,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      currencySymbol: data.currencySymbol.present
          ? data.currencySymbol.value
          : this.currencySymbol,
      currencyDecimalPlaces: data.currencyDecimalPlaces.present
          ? data.currencyDecimalPlaces.value
          : this.currencyDecimalPlaces,
      targetAmountMinor: data.targetAmountMinor.present
          ? data.targetAmountMinor.value
          : this.targetAmountMinor,
      currentAmountMinor: data.currentAmountMinor.present
          ? data.currentAmountMinor.value
          : this.currentAmountMinor,
      leftToSaveMinor: data.leftToSaveMinor.present
          ? data.leftToSaveMinor.value
          : this.leftToSaveMinor,
      percentage: data.percentage.present
          ? data.percentage.value
          : this.percentage,
      active: data.active.present ? data.active.value : this.active,
      order: data.order.present ? data.order.value : this.order,
      notes: data.notes.present ? data.notes.value : this.notes,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PiggyBank(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('accountId: $accountId, ')
          ..write('accountName: $accountName, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('currencyDecimalPlaces: $currencyDecimalPlaces, ')
          ..write('targetAmountMinor: $targetAmountMinor, ')
          ..write('currentAmountMinor: $currentAmountMinor, ')
          ..write('leftToSaveMinor: $leftToSaveMinor, ')
          ..write('percentage: $percentage, ')
          ..write('active: $active, ')
          ..write('order: $order, ')
          ..write('notes: $notes, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    accountId,
    accountName,
    currencyCode,
    currencySymbol,
    currencyDecimalPlaces,
    targetAmountMinor,
    currentAmountMinor,
    leftToSaveMinor,
    percentage,
    active,
    order,
    notes,
    updatedAt,
    syncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PiggyBank &&
          other.id == this.id &&
          other.name == this.name &&
          other.accountId == this.accountId &&
          other.accountName == this.accountName &&
          other.currencyCode == this.currencyCode &&
          other.currencySymbol == this.currencySymbol &&
          other.currencyDecimalPlaces == this.currencyDecimalPlaces &&
          other.targetAmountMinor == this.targetAmountMinor &&
          other.currentAmountMinor == this.currentAmountMinor &&
          other.leftToSaveMinor == this.leftToSaveMinor &&
          other.percentage == this.percentage &&
          other.active == this.active &&
          other.order == this.order &&
          other.notes == this.notes &&
          other.updatedAt == this.updatedAt &&
          other.syncedAt == this.syncedAt);
}

class PiggyBanksCompanion extends UpdateCompanion<PiggyBank> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> accountId;
  final Value<String?> accountName;
  final Value<String> currencyCode;
  final Value<String> currencySymbol;
  final Value<int> currencyDecimalPlaces;
  final Value<int> targetAmountMinor;
  final Value<int> currentAmountMinor;
  final Value<int> leftToSaveMinor;
  final Value<int?> percentage;
  final Value<bool> active;
  final Value<int> order;
  final Value<String?> notes;
  final Value<String?> updatedAt;
  final Value<DateTime?> syncedAt;
  final Value<int> rowid;
  const PiggyBanksCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.accountId = const Value.absent(),
    this.accountName = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.currencySymbol = const Value.absent(),
    this.currencyDecimalPlaces = const Value.absent(),
    this.targetAmountMinor = const Value.absent(),
    this.currentAmountMinor = const Value.absent(),
    this.leftToSaveMinor = const Value.absent(),
    this.percentage = const Value.absent(),
    this.active = const Value.absent(),
    this.order = const Value.absent(),
    this.notes = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PiggyBanksCompanion.insert({
    required String id,
    required String name,
    this.accountId = const Value.absent(),
    this.accountName = const Value.absent(),
    required String currencyCode,
    required String currencySymbol,
    this.currencyDecimalPlaces = const Value.absent(),
    this.targetAmountMinor = const Value.absent(),
    this.currentAmountMinor = const Value.absent(),
    this.leftToSaveMinor = const Value.absent(),
    this.percentage = const Value.absent(),
    this.active = const Value.absent(),
    this.order = const Value.absent(),
    this.notes = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       currencyCode = Value(currencyCode),
       currencySymbol = Value(currencySymbol);
  static Insertable<PiggyBank> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? accountId,
    Expression<String>? accountName,
    Expression<String>? currencyCode,
    Expression<String>? currencySymbol,
    Expression<int>? currencyDecimalPlaces,
    Expression<int>? targetAmountMinor,
    Expression<int>? currentAmountMinor,
    Expression<int>? leftToSaveMinor,
    Expression<int>? percentage,
    Expression<bool>? active,
    Expression<int>? order,
    Expression<String>? notes,
    Expression<String>? updatedAt,
    Expression<DateTime>? syncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (accountId != null) 'account_id': accountId,
      if (accountName != null) 'account_name': accountName,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (currencySymbol != null) 'currency_symbol': currencySymbol,
      if (currencyDecimalPlaces != null)
        'currency_decimal_places': currencyDecimalPlaces,
      if (targetAmountMinor != null) 'target_amount_minor': targetAmountMinor,
      if (currentAmountMinor != null)
        'current_amount_minor': currentAmountMinor,
      if (leftToSaveMinor != null) 'left_to_save_minor': leftToSaveMinor,
      if (percentage != null) 'percentage': percentage,
      if (active != null) 'active': active,
      if (order != null) 'order': order,
      if (notes != null) 'notes': notes,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PiggyBanksCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? accountId,
    Value<String?>? accountName,
    Value<String>? currencyCode,
    Value<String>? currencySymbol,
    Value<int>? currencyDecimalPlaces,
    Value<int>? targetAmountMinor,
    Value<int>? currentAmountMinor,
    Value<int>? leftToSaveMinor,
    Value<int?>? percentage,
    Value<bool>? active,
    Value<int>? order,
    Value<String?>? notes,
    Value<String?>? updatedAt,
    Value<DateTime?>? syncedAt,
    Value<int>? rowid,
  }) {
    return PiggyBanksCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      accountId: accountId ?? this.accountId,
      accountName: accountName ?? this.accountName,
      currencyCode: currencyCode ?? this.currencyCode,
      currencySymbol: currencySymbol ?? this.currencySymbol,
      currencyDecimalPlaces:
          currencyDecimalPlaces ?? this.currencyDecimalPlaces,
      targetAmountMinor: targetAmountMinor ?? this.targetAmountMinor,
      currentAmountMinor: currentAmountMinor ?? this.currentAmountMinor,
      leftToSaveMinor: leftToSaveMinor ?? this.leftToSaveMinor,
      percentage: percentage ?? this.percentage,
      active: active ?? this.active,
      order: order ?? this.order,
      notes: notes ?? this.notes,
      updatedAt: updatedAt ?? this.updatedAt,
      syncedAt: syncedAt ?? this.syncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (accountName.present) {
      map['account_name'] = Variable<String>(accountName.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (currencySymbol.present) {
      map['currency_symbol'] = Variable<String>(currencySymbol.value);
    }
    if (currencyDecimalPlaces.present) {
      map['currency_decimal_places'] = Variable<int>(
        currencyDecimalPlaces.value,
      );
    }
    if (targetAmountMinor.present) {
      map['target_amount_minor'] = Variable<int>(targetAmountMinor.value);
    }
    if (currentAmountMinor.present) {
      map['current_amount_minor'] = Variable<int>(currentAmountMinor.value);
    }
    if (leftToSaveMinor.present) {
      map['left_to_save_minor'] = Variable<int>(leftToSaveMinor.value);
    }
    if (percentage.present) {
      map['percentage'] = Variable<int>(percentage.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (order.present) {
      map['order'] = Variable<int>(order.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PiggyBanksCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('accountId: $accountId, ')
          ..write('accountName: $accountName, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('currencyDecimalPlaces: $currencyDecimalPlaces, ')
          ..write('targetAmountMinor: $targetAmountMinor, ')
          ..write('currentAmountMinor: $currentAmountMinor, ')
          ..write('leftToSaveMinor: $leftToSaveMinor, ')
          ..write('percentage: $percentage, ')
          ..write('active: $active, ')
          ..write('order: $order, ')
          ..write('notes: $notes, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TagsTable extends Tags with TableInfo<$TagsTable, Tag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tagMeta = const VerificationMeta('tag');
  @override
  late final GeneratedColumn<String> tag = GeneratedColumn<String>(
    'tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tag,
    description,
    date,
    updatedAt,
    syncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<Tag> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tag')) {
      context.handle(
        _tagMeta,
        tag.isAcceptableOrUnknown(data['tag']!, _tagMeta),
      );
    } else if (isInserting) {
      context.missing(_tagMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Tag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Tag(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
    );
  }

  @override
  $TagsTable createAlias(String alias) {
    return $TagsTable(attachedDatabase, alias);
  }
}

class Tag extends DataClass implements Insertable<Tag> {
  final String id;
  final String tag;
  final String? description;
  final String? date;
  final String? updatedAt;
  final DateTime? syncedAt;
  const Tag({
    required this.id,
    required this.tag,
    this.description,
    this.date,
    this.updatedAt,
    this.syncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tag'] = Variable<String>(tag);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || date != null) {
      map['date'] = Variable<String>(date);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    return map;
  }

  TagsCompanion toCompanion(bool nullToAbsent) {
    return TagsCompanion(
      id: Value(id),
      tag: Value(tag),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      date: date == null && nullToAbsent ? const Value.absent() : Value(date),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
    );
  }

  factory Tag.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Tag(
      id: serializer.fromJson<String>(json['id']),
      tag: serializer.fromJson<String>(json['tag']),
      description: serializer.fromJson<String?>(json['description']),
      date: serializer.fromJson<String?>(json['date']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tag': serializer.toJson<String>(tag),
      'description': serializer.toJson<String?>(description),
      'date': serializer.toJson<String?>(date),
      'updatedAt': serializer.toJson<String?>(updatedAt),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
    };
  }

  Tag copyWith({
    String? id,
    String? tag,
    Value<String?> description = const Value.absent(),
    Value<String?> date = const Value.absent(),
    Value<String?> updatedAt = const Value.absent(),
    Value<DateTime?> syncedAt = const Value.absent(),
  }) => Tag(
    id: id ?? this.id,
    tag: tag ?? this.tag,
    description: description.present ? description.value : this.description,
    date: date.present ? date.value : this.date,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
  );
  Tag copyWithCompanion(TagsCompanion data) {
    return Tag(
      id: data.id.present ? data.id.value : this.id,
      tag: data.tag.present ? data.tag.value : this.tag,
      description: data.description.present
          ? data.description.value
          : this.description,
      date: data.date.present ? data.date.value : this.date,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Tag(')
          ..write('id: $id, ')
          ..write('tag: $tag, ')
          ..write('description: $description, ')
          ..write('date: $date, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, tag, description, date, updatedAt, syncedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Tag &&
          other.id == this.id &&
          other.tag == this.tag &&
          other.description == this.description &&
          other.date == this.date &&
          other.updatedAt == this.updatedAt &&
          other.syncedAt == this.syncedAt);
}

class TagsCompanion extends UpdateCompanion<Tag> {
  final Value<String> id;
  final Value<String> tag;
  final Value<String?> description;
  final Value<String?> date;
  final Value<String?> updatedAt;
  final Value<DateTime?> syncedAt;
  final Value<int> rowid;
  const TagsCompanion({
    this.id = const Value.absent(),
    this.tag = const Value.absent(),
    this.description = const Value.absent(),
    this.date = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TagsCompanion.insert({
    required String id,
    required String tag,
    this.description = const Value.absent(),
    this.date = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tag = Value(tag);
  static Insertable<Tag> custom({
    Expression<String>? id,
    Expression<String>? tag,
    Expression<String>? description,
    Expression<String>? date,
    Expression<String>? updatedAt,
    Expression<DateTime>? syncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tag != null) 'tag': tag,
      if (description != null) 'description': description,
      if (date != null) 'date': date,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TagsCompanion copyWith({
    Value<String>? id,
    Value<String>? tag,
    Value<String?>? description,
    Value<String?>? date,
    Value<String?>? updatedAt,
    Value<DateTime?>? syncedAt,
    Value<int>? rowid,
  }) {
    return TagsCompanion(
      id: id ?? this.id,
      tag: tag ?? this.tag,
      description: description ?? this.description,
      date: date ?? this.date,
      updatedAt: updatedAt ?? this.updatedAt,
      syncedAt: syncedAt ?? this.syncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tag.present) {
      map['tag'] = Variable<String>(tag.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TagsCompanion(')
          ..write('id: $id, ')
          ..write('tag: $tag, ')
          ..write('description: $description, ')
          ..write('date: $date, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $JournalLinksTable extends JournalLinks
    with TableInfo<$JournalLinksTable, JournalLink> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalLinksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _linkTypeIdMeta = const VerificationMeta(
    'linkTypeId',
  );
  @override
  late final GeneratedColumn<String> linkTypeId = GeneratedColumn<String>(
    'link_type_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkTypeNameMeta = const VerificationMeta(
    'linkTypeName',
  );
  @override
  late final GeneratedColumn<String> linkTypeName = GeneratedColumn<String>(
    'link_type_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inwardLabelMeta = const VerificationMeta(
    'inwardLabel',
  );
  @override
  late final GeneratedColumn<String> inwardLabel = GeneratedColumn<String>(
    'inward_label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _outwardLabelMeta = const VerificationMeta(
    'outwardLabel',
  );
  @override
  late final GeneratedColumn<String> outwardLabel = GeneratedColumn<String>(
    'outward_label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _inwardIdMeta = const VerificationMeta(
    'inwardId',
  );
  @override
  late final GeneratedColumn<String> inwardId = GeneratedColumn<String>(
    'inward_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outwardIdMeta = const VerificationMeta(
    'outwardId',
  );
  @override
  late final GeneratedColumn<String> outwardId = GeneratedColumn<String>(
    'outward_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    linkTypeId,
    linkTypeName,
    inwardLabel,
    outwardLabel,
    inwardId,
    outwardId,
    notes,
    updatedAt,
    syncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_links';
  @override
  VerificationContext validateIntegrity(
    Insertable<JournalLink> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('link_type_id')) {
      context.handle(
        _linkTypeIdMeta,
        linkTypeId.isAcceptableOrUnknown(
          data['link_type_id']!,
          _linkTypeIdMeta,
        ),
      );
    }
    if (data.containsKey('link_type_name')) {
      context.handle(
        _linkTypeNameMeta,
        linkTypeName.isAcceptableOrUnknown(
          data['link_type_name']!,
          _linkTypeNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_linkTypeNameMeta);
    }
    if (data.containsKey('inward_label')) {
      context.handle(
        _inwardLabelMeta,
        inwardLabel.isAcceptableOrUnknown(
          data['inward_label']!,
          _inwardLabelMeta,
        ),
      );
    }
    if (data.containsKey('outward_label')) {
      context.handle(
        _outwardLabelMeta,
        outwardLabel.isAcceptableOrUnknown(
          data['outward_label']!,
          _outwardLabelMeta,
        ),
      );
    }
    if (data.containsKey('inward_id')) {
      context.handle(
        _inwardIdMeta,
        inwardId.isAcceptableOrUnknown(data['inward_id']!, _inwardIdMeta),
      );
    } else if (isInserting) {
      context.missing(_inwardIdMeta);
    }
    if (data.containsKey('outward_id')) {
      context.handle(
        _outwardIdMeta,
        outwardId.isAcceptableOrUnknown(data['outward_id']!, _outwardIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outwardIdMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JournalLink map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalLink(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      linkTypeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}link_type_id'],
      ),
      linkTypeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}link_type_name'],
      )!,
      inwardLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inward_label'],
      ),
      outwardLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outward_label'],
      ),
      inwardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inward_id'],
      )!,
      outwardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outward_id'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
    );
  }

  @override
  $JournalLinksTable createAlias(String alias) {
    return $JournalLinksTable(attachedDatabase, alias);
  }
}

class JournalLink extends DataClass implements Insertable<JournalLink> {
  final String id;
  final String? linkTypeId;
  final String linkTypeName;
  final String? inwardLabel;
  final String? outwardLabel;
  final String inwardId;
  final String outwardId;
  final String? notes;
  final String? updatedAt;
  final DateTime? syncedAt;
  const JournalLink({
    required this.id,
    this.linkTypeId,
    required this.linkTypeName,
    this.inwardLabel,
    this.outwardLabel,
    required this.inwardId,
    required this.outwardId,
    this.notes,
    this.updatedAt,
    this.syncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || linkTypeId != null) {
      map['link_type_id'] = Variable<String>(linkTypeId);
    }
    map['link_type_name'] = Variable<String>(linkTypeName);
    if (!nullToAbsent || inwardLabel != null) {
      map['inward_label'] = Variable<String>(inwardLabel);
    }
    if (!nullToAbsent || outwardLabel != null) {
      map['outward_label'] = Variable<String>(outwardLabel);
    }
    map['inward_id'] = Variable<String>(inwardId);
    map['outward_id'] = Variable<String>(outwardId);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    return map;
  }

  JournalLinksCompanion toCompanion(bool nullToAbsent) {
    return JournalLinksCompanion(
      id: Value(id),
      linkTypeId: linkTypeId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkTypeId),
      linkTypeName: Value(linkTypeName),
      inwardLabel: inwardLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(inwardLabel),
      outwardLabel: outwardLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(outwardLabel),
      inwardId: Value(inwardId),
      outwardId: Value(outwardId),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
    );
  }

  factory JournalLink.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalLink(
      id: serializer.fromJson<String>(json['id']),
      linkTypeId: serializer.fromJson<String?>(json['linkTypeId']),
      linkTypeName: serializer.fromJson<String>(json['linkTypeName']),
      inwardLabel: serializer.fromJson<String?>(json['inwardLabel']),
      outwardLabel: serializer.fromJson<String?>(json['outwardLabel']),
      inwardId: serializer.fromJson<String>(json['inwardId']),
      outwardId: serializer.fromJson<String>(json['outwardId']),
      notes: serializer.fromJson<String?>(json['notes']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'linkTypeId': serializer.toJson<String?>(linkTypeId),
      'linkTypeName': serializer.toJson<String>(linkTypeName),
      'inwardLabel': serializer.toJson<String?>(inwardLabel),
      'outwardLabel': serializer.toJson<String?>(outwardLabel),
      'inwardId': serializer.toJson<String>(inwardId),
      'outwardId': serializer.toJson<String>(outwardId),
      'notes': serializer.toJson<String?>(notes),
      'updatedAt': serializer.toJson<String?>(updatedAt),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
    };
  }

  JournalLink copyWith({
    String? id,
    Value<String?> linkTypeId = const Value.absent(),
    String? linkTypeName,
    Value<String?> inwardLabel = const Value.absent(),
    Value<String?> outwardLabel = const Value.absent(),
    String? inwardId,
    String? outwardId,
    Value<String?> notes = const Value.absent(),
    Value<String?> updatedAt = const Value.absent(),
    Value<DateTime?> syncedAt = const Value.absent(),
  }) => JournalLink(
    id: id ?? this.id,
    linkTypeId: linkTypeId.present ? linkTypeId.value : this.linkTypeId,
    linkTypeName: linkTypeName ?? this.linkTypeName,
    inwardLabel: inwardLabel.present ? inwardLabel.value : this.inwardLabel,
    outwardLabel: outwardLabel.present ? outwardLabel.value : this.outwardLabel,
    inwardId: inwardId ?? this.inwardId,
    outwardId: outwardId ?? this.outwardId,
    notes: notes.present ? notes.value : this.notes,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
  );
  JournalLink copyWithCompanion(JournalLinksCompanion data) {
    return JournalLink(
      id: data.id.present ? data.id.value : this.id,
      linkTypeId: data.linkTypeId.present
          ? data.linkTypeId.value
          : this.linkTypeId,
      linkTypeName: data.linkTypeName.present
          ? data.linkTypeName.value
          : this.linkTypeName,
      inwardLabel: data.inwardLabel.present
          ? data.inwardLabel.value
          : this.inwardLabel,
      outwardLabel: data.outwardLabel.present
          ? data.outwardLabel.value
          : this.outwardLabel,
      inwardId: data.inwardId.present ? data.inwardId.value : this.inwardId,
      outwardId: data.outwardId.present ? data.outwardId.value : this.outwardId,
      notes: data.notes.present ? data.notes.value : this.notes,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalLink(')
          ..write('id: $id, ')
          ..write('linkTypeId: $linkTypeId, ')
          ..write('linkTypeName: $linkTypeName, ')
          ..write('inwardLabel: $inwardLabel, ')
          ..write('outwardLabel: $outwardLabel, ')
          ..write('inwardId: $inwardId, ')
          ..write('outwardId: $outwardId, ')
          ..write('notes: $notes, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    linkTypeId,
    linkTypeName,
    inwardLabel,
    outwardLabel,
    inwardId,
    outwardId,
    notes,
    updatedAt,
    syncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalLink &&
          other.id == this.id &&
          other.linkTypeId == this.linkTypeId &&
          other.linkTypeName == this.linkTypeName &&
          other.inwardLabel == this.inwardLabel &&
          other.outwardLabel == this.outwardLabel &&
          other.inwardId == this.inwardId &&
          other.outwardId == this.outwardId &&
          other.notes == this.notes &&
          other.updatedAt == this.updatedAt &&
          other.syncedAt == this.syncedAt);
}

class JournalLinksCompanion extends UpdateCompanion<JournalLink> {
  final Value<String> id;
  final Value<String?> linkTypeId;
  final Value<String> linkTypeName;
  final Value<String?> inwardLabel;
  final Value<String?> outwardLabel;
  final Value<String> inwardId;
  final Value<String> outwardId;
  final Value<String?> notes;
  final Value<String?> updatedAt;
  final Value<DateTime?> syncedAt;
  final Value<int> rowid;
  const JournalLinksCompanion({
    this.id = const Value.absent(),
    this.linkTypeId = const Value.absent(),
    this.linkTypeName = const Value.absent(),
    this.inwardLabel = const Value.absent(),
    this.outwardLabel = const Value.absent(),
    this.inwardId = const Value.absent(),
    this.outwardId = const Value.absent(),
    this.notes = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  JournalLinksCompanion.insert({
    required String id,
    this.linkTypeId = const Value.absent(),
    required String linkTypeName,
    this.inwardLabel = const Value.absent(),
    this.outwardLabel = const Value.absent(),
    required String inwardId,
    required String outwardId,
    this.notes = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       linkTypeName = Value(linkTypeName),
       inwardId = Value(inwardId),
       outwardId = Value(outwardId);
  static Insertable<JournalLink> custom({
    Expression<String>? id,
    Expression<String>? linkTypeId,
    Expression<String>? linkTypeName,
    Expression<String>? inwardLabel,
    Expression<String>? outwardLabel,
    Expression<String>? inwardId,
    Expression<String>? outwardId,
    Expression<String>? notes,
    Expression<String>? updatedAt,
    Expression<DateTime>? syncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (linkTypeId != null) 'link_type_id': linkTypeId,
      if (linkTypeName != null) 'link_type_name': linkTypeName,
      if (inwardLabel != null) 'inward_label': inwardLabel,
      if (outwardLabel != null) 'outward_label': outwardLabel,
      if (inwardId != null) 'inward_id': inwardId,
      if (outwardId != null) 'outward_id': outwardId,
      if (notes != null) 'notes': notes,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  JournalLinksCompanion copyWith({
    Value<String>? id,
    Value<String?>? linkTypeId,
    Value<String>? linkTypeName,
    Value<String?>? inwardLabel,
    Value<String?>? outwardLabel,
    Value<String>? inwardId,
    Value<String>? outwardId,
    Value<String?>? notes,
    Value<String?>? updatedAt,
    Value<DateTime?>? syncedAt,
    Value<int>? rowid,
  }) {
    return JournalLinksCompanion(
      id: id ?? this.id,
      linkTypeId: linkTypeId ?? this.linkTypeId,
      linkTypeName: linkTypeName ?? this.linkTypeName,
      inwardLabel: inwardLabel ?? this.inwardLabel,
      outwardLabel: outwardLabel ?? this.outwardLabel,
      inwardId: inwardId ?? this.inwardId,
      outwardId: outwardId ?? this.outwardId,
      notes: notes ?? this.notes,
      updatedAt: updatedAt ?? this.updatedAt,
      syncedAt: syncedAt ?? this.syncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (linkTypeId.present) {
      map['link_type_id'] = Variable<String>(linkTypeId.value);
    }
    if (linkTypeName.present) {
      map['link_type_name'] = Variable<String>(linkTypeName.value);
    }
    if (inwardLabel.present) {
      map['inward_label'] = Variable<String>(inwardLabel.value);
    }
    if (outwardLabel.present) {
      map['outward_label'] = Variable<String>(outwardLabel.value);
    }
    if (inwardId.present) {
      map['inward_id'] = Variable<String>(inwardId.value);
    }
    if (outwardId.present) {
      map['outward_id'] = Variable<String>(outwardId.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalLinksCompanion(')
          ..write('id: $id, ')
          ..write('linkTypeId: $linkTypeId, ')
          ..write('linkTypeName: $linkTypeName, ')
          ..write('inwardLabel: $inwardLabel, ')
          ..write('outwardLabel: $outwardLabel, ')
          ..write('inwardId: $inwardId, ')
          ..write('outwardId: $outwardId, ')
          ..write('notes: $notes, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AttachmentsTable extends Attachments
    with TableInfo<$AttachmentsTable, Attachment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttachmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localIdMeta = const VerificationMeta(
    'localId',
  );
  @override
  late final GeneratedColumn<String> localId = GeneratedColumn<String>(
    'local_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remoteIdMeta = const VerificationMeta(
    'remoteId',
  );
  @override
  late final GeneratedColumn<String> remoteId = GeneratedColumn<String>(
    'remote_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attachableTypeMeta = const VerificationMeta(
    'attachableType',
  );
  @override
  late final GeneratedColumn<String> attachableType = GeneratedColumn<String>(
    'attachable_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('TransactionJournal'),
  );
  static const VerificationMeta _attachableIdMeta = const VerificationMeta(
    'attachableId',
  );
  @override
  late final GeneratedColumn<String> attachableId = GeneratedColumn<String>(
    'attachable_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _filenameMeta = const VerificationMeta(
    'filename',
  );
  @override
  late final GeneratedColumn<String> filename = GeneratedColumn<String>(
    'filename',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mimeMeta = const VerificationMeta('mime');
  @override
  late final GeneratedColumn<String> mime = GeneratedColumn<String>(
    'mime',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sizeMeta = const VerificationMeta('size');
  @override
  late final GeneratedColumn<int> size = GeneratedColumn<int>(
    'size',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _downloadUrlMeta = const VerificationMeta(
    'downloadUrl',
  );
  @override
  late final GeneratedColumn<String> downloadUrl = GeneratedColumn<String>(
    'download_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localPathMeta = const VerificationMeta(
    'localPath',
  );
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
    'local_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStateMeta = const VerificationMeta(
    'syncState',
  );
  @override
  late final GeneratedColumn<String> syncState = GeneratedColumn<String>(
    'sync_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    localId,
    remoteId,
    attachableType,
    attachableId,
    filename,
    title,
    notes,
    mime,
    size,
    downloadUrl,
    localPath,
    syncState,
    lastError,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attachments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Attachment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_id')) {
      context.handle(
        _localIdMeta,
        localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta),
      );
    } else if (isInserting) {
      context.missing(_localIdMeta);
    }
    if (data.containsKey('remote_id')) {
      context.handle(
        _remoteIdMeta,
        remoteId.isAcceptableOrUnknown(data['remote_id']!, _remoteIdMeta),
      );
    }
    if (data.containsKey('attachable_type')) {
      context.handle(
        _attachableTypeMeta,
        attachableType.isAcceptableOrUnknown(
          data['attachable_type']!,
          _attachableTypeMeta,
        ),
      );
    }
    if (data.containsKey('attachable_id')) {
      context.handle(
        _attachableIdMeta,
        attachableId.isAcceptableOrUnknown(
          data['attachable_id']!,
          _attachableIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_attachableIdMeta);
    }
    if (data.containsKey('filename')) {
      context.handle(
        _filenameMeta,
        filename.isAcceptableOrUnknown(data['filename']!, _filenameMeta),
      );
    } else if (isInserting) {
      context.missing(_filenameMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('mime')) {
      context.handle(
        _mimeMeta,
        mime.isAcceptableOrUnknown(data['mime']!, _mimeMeta),
      );
    }
    if (data.containsKey('size')) {
      context.handle(
        _sizeMeta,
        size.isAcceptableOrUnknown(data['size']!, _sizeMeta),
      );
    }
    if (data.containsKey('download_url')) {
      context.handle(
        _downloadUrlMeta,
        downloadUrl.isAcceptableOrUnknown(
          data['download_url']!,
          _downloadUrlMeta,
        ),
      );
    }
    if (data.containsKey('local_path')) {
      context.handle(
        _localPathMeta,
        localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta),
      );
    }
    if (data.containsKey('sync_state')) {
      context.handle(
        _syncStateMeta,
        syncState.isAcceptableOrUnknown(data['sync_state']!, _syncStateMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localId};
  @override
  Attachment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Attachment(
      localId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_id'],
      )!,
      remoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_id'],
      ),
      attachableType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attachable_type'],
      )!,
      attachableId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attachable_id'],
      )!,
      filename: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}filename'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      mime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime'],
      ),
      size: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size'],
      ),
      downloadUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}download_url'],
      ),
      localPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_path'],
      ),
      syncState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_state'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AttachmentsTable createAlias(String alias) {
    return $AttachmentsTable(attachedDatabase, alias);
  }
}

class Attachment extends DataClass implements Insertable<Attachment> {
  final String localId;
  final String? remoteId;
  final String attachableType;
  final String attachableId;
  final String filename;
  final String? title;
  final String? notes;
  final String? mime;
  final int? size;
  final String? downloadUrl;
  final String? localPath;
  final String syncState;
  final String? lastError;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Attachment({
    required this.localId,
    this.remoteId,
    required this.attachableType,
    required this.attachableId,
    required this.filename,
    this.title,
    this.notes,
    this.mime,
    this.size,
    this.downloadUrl,
    this.localPath,
    required this.syncState,
    this.lastError,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_id'] = Variable<String>(localId);
    if (!nullToAbsent || remoteId != null) {
      map['remote_id'] = Variable<String>(remoteId);
    }
    map['attachable_type'] = Variable<String>(attachableType);
    map['attachable_id'] = Variable<String>(attachableId);
    map['filename'] = Variable<String>(filename);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || mime != null) {
      map['mime'] = Variable<String>(mime);
    }
    if (!nullToAbsent || size != null) {
      map['size'] = Variable<int>(size);
    }
    if (!nullToAbsent || downloadUrl != null) {
      map['download_url'] = Variable<String>(downloadUrl);
    }
    if (!nullToAbsent || localPath != null) {
      map['local_path'] = Variable<String>(localPath);
    }
    map['sync_state'] = Variable<String>(syncState);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AttachmentsCompanion toCompanion(bool nullToAbsent) {
    return AttachmentsCompanion(
      localId: Value(localId),
      remoteId: remoteId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteId),
      attachableType: Value(attachableType),
      attachableId: Value(attachableId),
      filename: Value(filename),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      mime: mime == null && nullToAbsent ? const Value.absent() : Value(mime),
      size: size == null && nullToAbsent ? const Value.absent() : Value(size),
      downloadUrl: downloadUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(downloadUrl),
      localPath: localPath == null && nullToAbsent
          ? const Value.absent()
          : Value(localPath),
      syncState: Value(syncState),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Attachment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Attachment(
      localId: serializer.fromJson<String>(json['localId']),
      remoteId: serializer.fromJson<String?>(json['remoteId']),
      attachableType: serializer.fromJson<String>(json['attachableType']),
      attachableId: serializer.fromJson<String>(json['attachableId']),
      filename: serializer.fromJson<String>(json['filename']),
      title: serializer.fromJson<String?>(json['title']),
      notes: serializer.fromJson<String?>(json['notes']),
      mime: serializer.fromJson<String?>(json['mime']),
      size: serializer.fromJson<int?>(json['size']),
      downloadUrl: serializer.fromJson<String?>(json['downloadUrl']),
      localPath: serializer.fromJson<String?>(json['localPath']),
      syncState: serializer.fromJson<String>(json['syncState']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localId': serializer.toJson<String>(localId),
      'remoteId': serializer.toJson<String?>(remoteId),
      'attachableType': serializer.toJson<String>(attachableType),
      'attachableId': serializer.toJson<String>(attachableId),
      'filename': serializer.toJson<String>(filename),
      'title': serializer.toJson<String?>(title),
      'notes': serializer.toJson<String?>(notes),
      'mime': serializer.toJson<String?>(mime),
      'size': serializer.toJson<int?>(size),
      'downloadUrl': serializer.toJson<String?>(downloadUrl),
      'localPath': serializer.toJson<String?>(localPath),
      'syncState': serializer.toJson<String>(syncState),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Attachment copyWith({
    String? localId,
    Value<String?> remoteId = const Value.absent(),
    String? attachableType,
    String? attachableId,
    String? filename,
    Value<String?> title = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<String?> mime = const Value.absent(),
    Value<int?> size = const Value.absent(),
    Value<String?> downloadUrl = const Value.absent(),
    Value<String?> localPath = const Value.absent(),
    String? syncState,
    Value<String?> lastError = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Attachment(
    localId: localId ?? this.localId,
    remoteId: remoteId.present ? remoteId.value : this.remoteId,
    attachableType: attachableType ?? this.attachableType,
    attachableId: attachableId ?? this.attachableId,
    filename: filename ?? this.filename,
    title: title.present ? title.value : this.title,
    notes: notes.present ? notes.value : this.notes,
    mime: mime.present ? mime.value : this.mime,
    size: size.present ? size.value : this.size,
    downloadUrl: downloadUrl.present ? downloadUrl.value : this.downloadUrl,
    localPath: localPath.present ? localPath.value : this.localPath,
    syncState: syncState ?? this.syncState,
    lastError: lastError.present ? lastError.value : this.lastError,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Attachment copyWithCompanion(AttachmentsCompanion data) {
    return Attachment(
      localId: data.localId.present ? data.localId.value : this.localId,
      remoteId: data.remoteId.present ? data.remoteId.value : this.remoteId,
      attachableType: data.attachableType.present
          ? data.attachableType.value
          : this.attachableType,
      attachableId: data.attachableId.present
          ? data.attachableId.value
          : this.attachableId,
      filename: data.filename.present ? data.filename.value : this.filename,
      title: data.title.present ? data.title.value : this.title,
      notes: data.notes.present ? data.notes.value : this.notes,
      mime: data.mime.present ? data.mime.value : this.mime,
      size: data.size.present ? data.size.value : this.size,
      downloadUrl: data.downloadUrl.present
          ? data.downloadUrl.value
          : this.downloadUrl,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      syncState: data.syncState.present ? data.syncState.value : this.syncState,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Attachment(')
          ..write('localId: $localId, ')
          ..write('remoteId: $remoteId, ')
          ..write('attachableType: $attachableType, ')
          ..write('attachableId: $attachableId, ')
          ..write('filename: $filename, ')
          ..write('title: $title, ')
          ..write('notes: $notes, ')
          ..write('mime: $mime, ')
          ..write('size: $size, ')
          ..write('downloadUrl: $downloadUrl, ')
          ..write('localPath: $localPath, ')
          ..write('syncState: $syncState, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    localId,
    remoteId,
    attachableType,
    attachableId,
    filename,
    title,
    notes,
    mime,
    size,
    downloadUrl,
    localPath,
    syncState,
    lastError,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Attachment &&
          other.localId == this.localId &&
          other.remoteId == this.remoteId &&
          other.attachableType == this.attachableType &&
          other.attachableId == this.attachableId &&
          other.filename == this.filename &&
          other.title == this.title &&
          other.notes == this.notes &&
          other.mime == this.mime &&
          other.size == this.size &&
          other.downloadUrl == this.downloadUrl &&
          other.localPath == this.localPath &&
          other.syncState == this.syncState &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AttachmentsCompanion extends UpdateCompanion<Attachment> {
  final Value<String> localId;
  final Value<String?> remoteId;
  final Value<String> attachableType;
  final Value<String> attachableId;
  final Value<String> filename;
  final Value<String?> title;
  final Value<String?> notes;
  final Value<String?> mime;
  final Value<int?> size;
  final Value<String?> downloadUrl;
  final Value<String?> localPath;
  final Value<String> syncState;
  final Value<String?> lastError;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AttachmentsCompanion({
    this.localId = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.attachableType = const Value.absent(),
    this.attachableId = const Value.absent(),
    this.filename = const Value.absent(),
    this.title = const Value.absent(),
    this.notes = const Value.absent(),
    this.mime = const Value.absent(),
    this.size = const Value.absent(),
    this.downloadUrl = const Value.absent(),
    this.localPath = const Value.absent(),
    this.syncState = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttachmentsCompanion.insert({
    required String localId,
    this.remoteId = const Value.absent(),
    this.attachableType = const Value.absent(),
    required String attachableId,
    required String filename,
    this.title = const Value.absent(),
    this.notes = const Value.absent(),
    this.mime = const Value.absent(),
    this.size = const Value.absent(),
    this.downloadUrl = const Value.absent(),
    this.localPath = const Value.absent(),
    this.syncState = const Value.absent(),
    this.lastError = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : localId = Value(localId),
       attachableId = Value(attachableId),
       filename = Value(filename),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Attachment> custom({
    Expression<String>? localId,
    Expression<String>? remoteId,
    Expression<String>? attachableType,
    Expression<String>? attachableId,
    Expression<String>? filename,
    Expression<String>? title,
    Expression<String>? notes,
    Expression<String>? mime,
    Expression<int>? size,
    Expression<String>? downloadUrl,
    Expression<String>? localPath,
    Expression<String>? syncState,
    Expression<String>? lastError,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (localId != null) 'local_id': localId,
      if (remoteId != null) 'remote_id': remoteId,
      if (attachableType != null) 'attachable_type': attachableType,
      if (attachableId != null) 'attachable_id': attachableId,
      if (filename != null) 'filename': filename,
      if (title != null) 'title': title,
      if (notes != null) 'notes': notes,
      if (mime != null) 'mime': mime,
      if (size != null) 'size': size,
      if (downloadUrl != null) 'download_url': downloadUrl,
      if (localPath != null) 'local_path': localPath,
      if (syncState != null) 'sync_state': syncState,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttachmentsCompanion copyWith({
    Value<String>? localId,
    Value<String?>? remoteId,
    Value<String>? attachableType,
    Value<String>? attachableId,
    Value<String>? filename,
    Value<String?>? title,
    Value<String?>? notes,
    Value<String?>? mime,
    Value<int?>? size,
    Value<String?>? downloadUrl,
    Value<String?>? localPath,
    Value<String>? syncState,
    Value<String?>? lastError,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return AttachmentsCompanion(
      localId: localId ?? this.localId,
      remoteId: remoteId ?? this.remoteId,
      attachableType: attachableType ?? this.attachableType,
      attachableId: attachableId ?? this.attachableId,
      filename: filename ?? this.filename,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      mime: mime ?? this.mime,
      size: size ?? this.size,
      downloadUrl: downloadUrl ?? this.downloadUrl,
      localPath: localPath ?? this.localPath,
      syncState: syncState ?? this.syncState,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localId.present) {
      map['local_id'] = Variable<String>(localId.value);
    }
    if (remoteId.present) {
      map['remote_id'] = Variable<String>(remoteId.value);
    }
    if (attachableType.present) {
      map['attachable_type'] = Variable<String>(attachableType.value);
    }
    if (attachableId.present) {
      map['attachable_id'] = Variable<String>(attachableId.value);
    }
    if (filename.present) {
      map['filename'] = Variable<String>(filename.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (mime.present) {
      map['mime'] = Variable<String>(mime.value);
    }
    if (size.present) {
      map['size'] = Variable<int>(size.value);
    }
    if (downloadUrl.present) {
      map['download_url'] = Variable<String>(downloadUrl.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (syncState.present) {
      map['sync_state'] = Variable<String>(syncState.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttachmentsCompanion(')
          ..write('localId: $localId, ')
          ..write('remoteId: $remoteId, ')
          ..write('attachableType: $attachableType, ')
          ..write('attachableId: $attachableId, ')
          ..write('filename: $filename, ')
          ..write('title: $title, ')
          ..write('notes: $notes, ')
          ..write('mime: $mime, ')
          ..write('size: $size, ')
          ..write('downloadUrl: $downloadUrl, ')
          ..write('localPath: $localPath, ')
          ..write('syncState: $syncState, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, Transaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localIdMeta = const VerificationMeta(
    'localId',
  );
  @override
  late final GeneratedColumn<String> localId = GeneratedColumn<String>(
    'local_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _externalIdMeta = const VerificationMeta(
    'externalId',
  );
  @override
  late final GeneratedColumn<String> externalId = GeneratedColumn<String>(
    'external_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteIdMeta = const VerificationMeta(
    'remoteId',
  );
  @override
  late final GeneratedColumn<String> remoteId = GeneratedColumn<String>(
    'remote_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transactionJournalIdMeta =
      const VerificationMeta('transactionJournalId');
  @override
  late final GeneratedColumn<String> transactionJournalId =
      GeneratedColumn<String>(
        'transaction_journal_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pcAmountMinorMeta = const VerificationMeta(
    'pcAmountMinor',
  );
  @override
  late final GeneratedColumn<int> pcAmountMinor = GeneratedColumn<int>(
    'pc_amount_minor',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _foreignAmountMinorMeta =
      const VerificationMeta('foreignAmountMinor');
  @override
  late final GeneratedColumn<int> foreignAmountMinor = GeneratedColumn<int>(
    'foreign_amount_minor',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currencyIdMeta = const VerificationMeta(
    'currencyId',
  );
  @override
  late final GeneratedColumn<String> currencyId = GeneratedColumn<String>(
    'currency_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencySymbolMeta = const VerificationMeta(
    'currencySymbol',
  );
  @override
  late final GeneratedColumn<String> currencySymbol = GeneratedColumn<String>(
    'currency_symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyDecimalPlacesMeta =
      const VerificationMeta('currencyDecimalPlaces');
  @override
  late final GeneratedColumn<int> currencyDecimalPlaces = GeneratedColumn<int>(
    'currency_decimal_places',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _foreignCurrencyCodeMeta =
      const VerificationMeta('foreignCurrencyCode');
  @override
  late final GeneratedColumn<String> foreignCurrencyCode =
      GeneratedColumn<String>(
        'foreign_currency_code',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _foreignCurrencySymbolMeta =
      const VerificationMeta('foreignCurrencySymbol');
  @override
  late final GeneratedColumn<String> foreignCurrencySymbol =
      GeneratedColumn<String>(
        'foreign_currency_symbol',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _foreignCurrencyDecimalPlacesMeta =
      const VerificationMeta('foreignCurrencyDecimalPlaces');
  @override
  late final GeneratedColumn<int> foreignCurrencyDecimalPlaces =
      GeneratedColumn<int>(
        'foreign_currency_decimal_places',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _primaryCurrencyIdMeta = const VerificationMeta(
    'primaryCurrencyId',
  );
  @override
  late final GeneratedColumn<String> primaryCurrencyId =
      GeneratedColumn<String>(
        'primary_currency_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _primaryCurrencyCodeMeta =
      const VerificationMeta('primaryCurrencyCode');
  @override
  late final GeneratedColumn<String> primaryCurrencyCode =
      GeneratedColumn<String>(
        'primary_currency_code',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _primaryCurrencySymbolMeta =
      const VerificationMeta('primaryCurrencySymbol');
  @override
  late final GeneratedColumn<String> primaryCurrencySymbol =
      GeneratedColumn<String>(
        'primary_currency_symbol',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _primaryCurrencyDecimalPlacesMeta =
      const VerificationMeta('primaryCurrencyDecimalPlaces');
  @override
  late final GeneratedColumn<int> primaryCurrencyDecimalPlaces =
      GeneratedColumn<int>(
        'primary_currency_decimal_places',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<String> sourceId = GeneratedColumn<String>(
    'source_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceNameMeta = const VerificationMeta(
    'sourceName',
  );
  @override
  late final GeneratedColumn<String> sourceName = GeneratedColumn<String>(
    'source_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  @override
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
    'source_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _destinationIdMeta = const VerificationMeta(
    'destinationId',
  );
  @override
  late final GeneratedColumn<String> destinationId = GeneratedColumn<String>(
    'destination_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _destinationNameMeta = const VerificationMeta(
    'destinationName',
  );
  @override
  late final GeneratedColumn<String> destinationName = GeneratedColumn<String>(
    'destination_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _destinationTypeMeta = const VerificationMeta(
    'destinationType',
  );
  @override
  late final GeneratedColumn<String> destinationType = GeneratedColumn<String>(
    'destination_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryNameMeta = const VerificationMeta(
    'categoryName',
  );
  @override
  late final GeneratedColumn<String> categoryName = GeneratedColumn<String>(
    'category_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _budgetIdMeta = const VerificationMeta(
    'budgetId',
  );
  @override
  late final GeneratedColumn<String> budgetId = GeneratedColumn<String>(
    'budget_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _budgetNameMeta = const VerificationMeta(
    'budgetName',
  );
  @override
  late final GeneratedColumn<String> budgetName = GeneratedColumn<String>(
    'budget_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _piggyBankIdMeta = const VerificationMeta(
    'piggyBankId',
  );
  @override
  late final GeneratedColumn<String> piggyBankId = GeneratedColumn<String>(
    'piggy_bank_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _piggyBankNameMeta = const VerificationMeta(
    'piggyBankName',
  );
  @override
  late final GeneratedColumn<String> piggyBankName = GeneratedColumn<String>(
    'piggy_bank_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tagsJsonMeta = const VerificationMeta(
    'tagsJson',
  );
  @override
  late final GeneratedColumn<String> tagsJson = GeneratedColumn<String>(
    'tags_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reconciledMeta = const VerificationMeta(
    'reconciled',
  );
  @override
  late final GeneratedColumn<bool> reconciled = GeneratedColumn<bool>(
    'reconciled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reconciled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _splitCountMeta = const VerificationMeta(
    'splitCount',
  );
  @override
  late final GeneratedColumn<int> splitCount = GeneratedColumn<int>(
    'split_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _syncStateMeta = const VerificationMeta(
    'syncState',
  );
  @override
  late final GeneratedColumn<String> syncState = GeneratedColumn<String>(
    'sync_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    localId,
    externalId,
    remoteId,
    transactionJournalId,
    type,
    date,
    amountMinor,
    pcAmountMinor,
    foreignAmountMinor,
    currencyId,
    currencyCode,
    currencySymbol,
    currencyDecimalPlaces,
    foreignCurrencyCode,
    foreignCurrencySymbol,
    foreignCurrencyDecimalPlaces,
    primaryCurrencyId,
    primaryCurrencyCode,
    primaryCurrencySymbol,
    primaryCurrencyDecimalPlaces,
    sourceId,
    sourceName,
    sourceType,
    destinationId,
    destinationName,
    destinationType,
    categoryId,
    categoryName,
    budgetId,
    budgetName,
    piggyBankId,
    piggyBankName,
    description,
    notes,
    tagsJson,
    reconciled,
    isDeleted,
    splitCount,
    syncState,
    lastError,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Transaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_id')) {
      context.handle(
        _localIdMeta,
        localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta),
      );
    } else if (isInserting) {
      context.missing(_localIdMeta);
    }
    if (data.containsKey('external_id')) {
      context.handle(
        _externalIdMeta,
        externalId.isAcceptableOrUnknown(data['external_id']!, _externalIdMeta),
      );
    }
    if (data.containsKey('remote_id')) {
      context.handle(
        _remoteIdMeta,
        remoteId.isAcceptableOrUnknown(data['remote_id']!, _remoteIdMeta),
      );
    }
    if (data.containsKey('transaction_journal_id')) {
      context.handle(
        _transactionJournalIdMeta,
        transactionJournalId.isAcceptableOrUnknown(
          data['transaction_journal_id']!,
          _transactionJournalIdMeta,
        ),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    if (data.containsKey('pc_amount_minor')) {
      context.handle(
        _pcAmountMinorMeta,
        pcAmountMinor.isAcceptableOrUnknown(
          data['pc_amount_minor']!,
          _pcAmountMinorMeta,
        ),
      );
    }
    if (data.containsKey('foreign_amount_minor')) {
      context.handle(
        _foreignAmountMinorMeta,
        foreignAmountMinor.isAcceptableOrUnknown(
          data['foreign_amount_minor']!,
          _foreignAmountMinorMeta,
        ),
      );
    }
    if (data.containsKey('currency_id')) {
      context.handle(
        _currencyIdMeta,
        currencyId.isAcceptableOrUnknown(data['currency_id']!, _currencyIdMeta),
      );
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('currency_symbol')) {
      context.handle(
        _currencySymbolMeta,
        currencySymbol.isAcceptableOrUnknown(
          data['currency_symbol']!,
          _currencySymbolMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencySymbolMeta);
    }
    if (data.containsKey('currency_decimal_places')) {
      context.handle(
        _currencyDecimalPlacesMeta,
        currencyDecimalPlaces.isAcceptableOrUnknown(
          data['currency_decimal_places']!,
          _currencyDecimalPlacesMeta,
        ),
      );
    }
    if (data.containsKey('foreign_currency_code')) {
      context.handle(
        _foreignCurrencyCodeMeta,
        foreignCurrencyCode.isAcceptableOrUnknown(
          data['foreign_currency_code']!,
          _foreignCurrencyCodeMeta,
        ),
      );
    }
    if (data.containsKey('foreign_currency_symbol')) {
      context.handle(
        _foreignCurrencySymbolMeta,
        foreignCurrencySymbol.isAcceptableOrUnknown(
          data['foreign_currency_symbol']!,
          _foreignCurrencySymbolMeta,
        ),
      );
    }
    if (data.containsKey('foreign_currency_decimal_places')) {
      context.handle(
        _foreignCurrencyDecimalPlacesMeta,
        foreignCurrencyDecimalPlaces.isAcceptableOrUnknown(
          data['foreign_currency_decimal_places']!,
          _foreignCurrencyDecimalPlacesMeta,
        ),
      );
    }
    if (data.containsKey('primary_currency_id')) {
      context.handle(
        _primaryCurrencyIdMeta,
        primaryCurrencyId.isAcceptableOrUnknown(
          data['primary_currency_id']!,
          _primaryCurrencyIdMeta,
        ),
      );
    }
    if (data.containsKey('primary_currency_code')) {
      context.handle(
        _primaryCurrencyCodeMeta,
        primaryCurrencyCode.isAcceptableOrUnknown(
          data['primary_currency_code']!,
          _primaryCurrencyCodeMeta,
        ),
      );
    }
    if (data.containsKey('primary_currency_symbol')) {
      context.handle(
        _primaryCurrencySymbolMeta,
        primaryCurrencySymbol.isAcceptableOrUnknown(
          data['primary_currency_symbol']!,
          _primaryCurrencySymbolMeta,
        ),
      );
    }
    if (data.containsKey('primary_currency_decimal_places')) {
      context.handle(
        _primaryCurrencyDecimalPlacesMeta,
        primaryCurrencyDecimalPlaces.isAcceptableOrUnknown(
          data['primary_currency_decimal_places']!,
          _primaryCurrencyDecimalPlacesMeta,
        ),
      );
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    }
    if (data.containsKey('source_name')) {
      context.handle(
        _sourceNameMeta,
        sourceName.isAcceptableOrUnknown(data['source_name']!, _sourceNameMeta),
      );
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    }
    if (data.containsKey('destination_id')) {
      context.handle(
        _destinationIdMeta,
        destinationId.isAcceptableOrUnknown(
          data['destination_id']!,
          _destinationIdMeta,
        ),
      );
    }
    if (data.containsKey('destination_name')) {
      context.handle(
        _destinationNameMeta,
        destinationName.isAcceptableOrUnknown(
          data['destination_name']!,
          _destinationNameMeta,
        ),
      );
    }
    if (data.containsKey('destination_type')) {
      context.handle(
        _destinationTypeMeta,
        destinationType.isAcceptableOrUnknown(
          data['destination_type']!,
          _destinationTypeMeta,
        ),
      );
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('category_name')) {
      context.handle(
        _categoryNameMeta,
        categoryName.isAcceptableOrUnknown(
          data['category_name']!,
          _categoryNameMeta,
        ),
      );
    }
    if (data.containsKey('budget_id')) {
      context.handle(
        _budgetIdMeta,
        budgetId.isAcceptableOrUnknown(data['budget_id']!, _budgetIdMeta),
      );
    }
    if (data.containsKey('budget_name')) {
      context.handle(
        _budgetNameMeta,
        budgetName.isAcceptableOrUnknown(data['budget_name']!, _budgetNameMeta),
      );
    }
    if (data.containsKey('piggy_bank_id')) {
      context.handle(
        _piggyBankIdMeta,
        piggyBankId.isAcceptableOrUnknown(
          data['piggy_bank_id']!,
          _piggyBankIdMeta,
        ),
      );
    }
    if (data.containsKey('piggy_bank_name')) {
      context.handle(
        _piggyBankNameMeta,
        piggyBankName.isAcceptableOrUnknown(
          data['piggy_bank_name']!,
          _piggyBankNameMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('tags_json')) {
      context.handle(
        _tagsJsonMeta,
        tagsJson.isAcceptableOrUnknown(data['tags_json']!, _tagsJsonMeta),
      );
    }
    if (data.containsKey('reconciled')) {
      context.handle(
        _reconciledMeta,
        reconciled.isAcceptableOrUnknown(data['reconciled']!, _reconciledMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('split_count')) {
      context.handle(
        _splitCountMeta,
        splitCount.isAcceptableOrUnknown(data['split_count']!, _splitCountMeta),
      );
    }
    if (data.containsKey('sync_state')) {
      context.handle(
        _syncStateMeta,
        syncState.isAcceptableOrUnknown(data['sync_state']!, _syncStateMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localId};
  @override
  Transaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transaction(
      localId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_id'],
      )!,
      externalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}external_id'],
      ),
      remoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_id'],
      ),
      transactionJournalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_journal_id'],
      ),
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
      pcAmountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pc_amount_minor'],
      ),
      foreignAmountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}foreign_amount_minor'],
      ),
      currencyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_id'],
      ),
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      currencySymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_symbol'],
      )!,
      currencyDecimalPlaces: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}currency_decimal_places'],
      )!,
      foreignCurrencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foreign_currency_code'],
      ),
      foreignCurrencySymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foreign_currency_symbol'],
      ),
      foreignCurrencyDecimalPlaces: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}foreign_currency_decimal_places'],
      ),
      primaryCurrencyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_currency_id'],
      ),
      primaryCurrencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_currency_code'],
      ),
      primaryCurrencySymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_currency_symbol'],
      ),
      primaryCurrencyDecimalPlaces: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}primary_currency_decimal_places'],
      ),
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_id'],
      ),
      sourceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_name'],
      ),
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_type'],
      ),
      destinationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}destination_id'],
      ),
      destinationName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}destination_name'],
      ),
      destinationType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}destination_type'],
      ),
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      ),
      categoryName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_name'],
      ),
      budgetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}budget_id'],
      ),
      budgetName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}budget_name'],
      ),
      piggyBankId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}piggy_bank_id'],
      ),
      piggyBankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}piggy_bank_name'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      tagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags_json'],
      ),
      reconciled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reconciled'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      splitCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}split_count'],
      )!,
      syncState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_state'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }
}

class Transaction extends DataClass implements Insertable<Transaction> {
  final String localId;
  final String? externalId;
  final String? remoteId;
  final String? transactionJournalId;
  final String type;
  final DateTime date;
  final int amountMinor;
  final int? pcAmountMinor;
  final int? foreignAmountMinor;
  final String? currencyId;
  final String currencyCode;
  final String currencySymbol;
  final int currencyDecimalPlaces;
  final String? foreignCurrencyCode;
  final String? foreignCurrencySymbol;
  final int? foreignCurrencyDecimalPlaces;
  final String? primaryCurrencyId;
  final String? primaryCurrencyCode;
  final String? primaryCurrencySymbol;
  final int? primaryCurrencyDecimalPlaces;
  final String? sourceId;
  final String? sourceName;
  final String? sourceType;
  final String? destinationId;
  final String? destinationName;
  final String? destinationType;
  final String? categoryId;
  final String? categoryName;
  final String? budgetId;
  final String? budgetName;
  final String? piggyBankId;
  final String? piggyBankName;
  final String description;
  final String? notes;
  final String? tagsJson;
  final bool reconciled;
  final bool isDeleted;
  final int splitCount;
  final String syncState;
  final String? lastError;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Transaction({
    required this.localId,
    this.externalId,
    this.remoteId,
    this.transactionJournalId,
    required this.type,
    required this.date,
    required this.amountMinor,
    this.pcAmountMinor,
    this.foreignAmountMinor,
    this.currencyId,
    required this.currencyCode,
    required this.currencySymbol,
    required this.currencyDecimalPlaces,
    this.foreignCurrencyCode,
    this.foreignCurrencySymbol,
    this.foreignCurrencyDecimalPlaces,
    this.primaryCurrencyId,
    this.primaryCurrencyCode,
    this.primaryCurrencySymbol,
    this.primaryCurrencyDecimalPlaces,
    this.sourceId,
    this.sourceName,
    this.sourceType,
    this.destinationId,
    this.destinationName,
    this.destinationType,
    this.categoryId,
    this.categoryName,
    this.budgetId,
    this.budgetName,
    this.piggyBankId,
    this.piggyBankName,
    required this.description,
    this.notes,
    this.tagsJson,
    required this.reconciled,
    required this.isDeleted,
    required this.splitCount,
    required this.syncState,
    this.lastError,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_id'] = Variable<String>(localId);
    if (!nullToAbsent || externalId != null) {
      map['external_id'] = Variable<String>(externalId);
    }
    if (!nullToAbsent || remoteId != null) {
      map['remote_id'] = Variable<String>(remoteId);
    }
    if (!nullToAbsent || transactionJournalId != null) {
      map['transaction_journal_id'] = Variable<String>(transactionJournalId);
    }
    map['type'] = Variable<String>(type);
    map['date'] = Variable<DateTime>(date);
    map['amount_minor'] = Variable<int>(amountMinor);
    if (!nullToAbsent || pcAmountMinor != null) {
      map['pc_amount_minor'] = Variable<int>(pcAmountMinor);
    }
    if (!nullToAbsent || foreignAmountMinor != null) {
      map['foreign_amount_minor'] = Variable<int>(foreignAmountMinor);
    }
    if (!nullToAbsent || currencyId != null) {
      map['currency_id'] = Variable<String>(currencyId);
    }
    map['currency_code'] = Variable<String>(currencyCode);
    map['currency_symbol'] = Variable<String>(currencySymbol);
    map['currency_decimal_places'] = Variable<int>(currencyDecimalPlaces);
    if (!nullToAbsent || foreignCurrencyCode != null) {
      map['foreign_currency_code'] = Variable<String>(foreignCurrencyCode);
    }
    if (!nullToAbsent || foreignCurrencySymbol != null) {
      map['foreign_currency_symbol'] = Variable<String>(foreignCurrencySymbol);
    }
    if (!nullToAbsent || foreignCurrencyDecimalPlaces != null) {
      map['foreign_currency_decimal_places'] = Variable<int>(
        foreignCurrencyDecimalPlaces,
      );
    }
    if (!nullToAbsent || primaryCurrencyId != null) {
      map['primary_currency_id'] = Variable<String>(primaryCurrencyId);
    }
    if (!nullToAbsent || primaryCurrencyCode != null) {
      map['primary_currency_code'] = Variable<String>(primaryCurrencyCode);
    }
    if (!nullToAbsent || primaryCurrencySymbol != null) {
      map['primary_currency_symbol'] = Variable<String>(primaryCurrencySymbol);
    }
    if (!nullToAbsent || primaryCurrencyDecimalPlaces != null) {
      map['primary_currency_decimal_places'] = Variable<int>(
        primaryCurrencyDecimalPlaces,
      );
    }
    if (!nullToAbsent || sourceId != null) {
      map['source_id'] = Variable<String>(sourceId);
    }
    if (!nullToAbsent || sourceName != null) {
      map['source_name'] = Variable<String>(sourceName);
    }
    if (!nullToAbsent || sourceType != null) {
      map['source_type'] = Variable<String>(sourceType);
    }
    if (!nullToAbsent || destinationId != null) {
      map['destination_id'] = Variable<String>(destinationId);
    }
    if (!nullToAbsent || destinationName != null) {
      map['destination_name'] = Variable<String>(destinationName);
    }
    if (!nullToAbsent || destinationType != null) {
      map['destination_type'] = Variable<String>(destinationType);
    }
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<String>(categoryId);
    }
    if (!nullToAbsent || categoryName != null) {
      map['category_name'] = Variable<String>(categoryName);
    }
    if (!nullToAbsent || budgetId != null) {
      map['budget_id'] = Variable<String>(budgetId);
    }
    if (!nullToAbsent || budgetName != null) {
      map['budget_name'] = Variable<String>(budgetName);
    }
    if (!nullToAbsent || piggyBankId != null) {
      map['piggy_bank_id'] = Variable<String>(piggyBankId);
    }
    if (!nullToAbsent || piggyBankName != null) {
      map['piggy_bank_name'] = Variable<String>(piggyBankName);
    }
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || tagsJson != null) {
      map['tags_json'] = Variable<String>(tagsJson);
    }
    map['reconciled'] = Variable<bool>(reconciled);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['split_count'] = Variable<int>(splitCount);
    map['sync_state'] = Variable<String>(syncState);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      localId: Value(localId),
      externalId: externalId == null && nullToAbsent
          ? const Value.absent()
          : Value(externalId),
      remoteId: remoteId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteId),
      transactionJournalId: transactionJournalId == null && nullToAbsent
          ? const Value.absent()
          : Value(transactionJournalId),
      type: Value(type),
      date: Value(date),
      amountMinor: Value(amountMinor),
      pcAmountMinor: pcAmountMinor == null && nullToAbsent
          ? const Value.absent()
          : Value(pcAmountMinor),
      foreignAmountMinor: foreignAmountMinor == null && nullToAbsent
          ? const Value.absent()
          : Value(foreignAmountMinor),
      currencyId: currencyId == null && nullToAbsent
          ? const Value.absent()
          : Value(currencyId),
      currencyCode: Value(currencyCode),
      currencySymbol: Value(currencySymbol),
      currencyDecimalPlaces: Value(currencyDecimalPlaces),
      foreignCurrencyCode: foreignCurrencyCode == null && nullToAbsent
          ? const Value.absent()
          : Value(foreignCurrencyCode),
      foreignCurrencySymbol: foreignCurrencySymbol == null && nullToAbsent
          ? const Value.absent()
          : Value(foreignCurrencySymbol),
      foreignCurrencyDecimalPlaces:
          foreignCurrencyDecimalPlaces == null && nullToAbsent
          ? const Value.absent()
          : Value(foreignCurrencyDecimalPlaces),
      primaryCurrencyId: primaryCurrencyId == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryCurrencyId),
      primaryCurrencyCode: primaryCurrencyCode == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryCurrencyCode),
      primaryCurrencySymbol: primaryCurrencySymbol == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryCurrencySymbol),
      primaryCurrencyDecimalPlaces:
          primaryCurrencyDecimalPlaces == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryCurrencyDecimalPlaces),
      sourceId: sourceId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceId),
      sourceName: sourceName == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceName),
      sourceType: sourceType == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceType),
      destinationId: destinationId == null && nullToAbsent
          ? const Value.absent()
          : Value(destinationId),
      destinationName: destinationName == null && nullToAbsent
          ? const Value.absent()
          : Value(destinationName),
      destinationType: destinationType == null && nullToAbsent
          ? const Value.absent()
          : Value(destinationType),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      categoryName: categoryName == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryName),
      budgetId: budgetId == null && nullToAbsent
          ? const Value.absent()
          : Value(budgetId),
      budgetName: budgetName == null && nullToAbsent
          ? const Value.absent()
          : Value(budgetName),
      piggyBankId: piggyBankId == null && nullToAbsent
          ? const Value.absent()
          : Value(piggyBankId),
      piggyBankName: piggyBankName == null && nullToAbsent
          ? const Value.absent()
          : Value(piggyBankName),
      description: Value(description),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      tagsJson: tagsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(tagsJson),
      reconciled: Value(reconciled),
      isDeleted: Value(isDeleted),
      splitCount: Value(splitCount),
      syncState: Value(syncState),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Transaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transaction(
      localId: serializer.fromJson<String>(json['localId']),
      externalId: serializer.fromJson<String?>(json['externalId']),
      remoteId: serializer.fromJson<String?>(json['remoteId']),
      transactionJournalId: serializer.fromJson<String?>(
        json['transactionJournalId'],
      ),
      type: serializer.fromJson<String>(json['type']),
      date: serializer.fromJson<DateTime>(json['date']),
      amountMinor: serializer.fromJson<int>(json['amountMinor']),
      pcAmountMinor: serializer.fromJson<int?>(json['pcAmountMinor']),
      foreignAmountMinor: serializer.fromJson<int?>(json['foreignAmountMinor']),
      currencyId: serializer.fromJson<String?>(json['currencyId']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      currencySymbol: serializer.fromJson<String>(json['currencySymbol']),
      currencyDecimalPlaces: serializer.fromJson<int>(
        json['currencyDecimalPlaces'],
      ),
      foreignCurrencyCode: serializer.fromJson<String?>(
        json['foreignCurrencyCode'],
      ),
      foreignCurrencySymbol: serializer.fromJson<String?>(
        json['foreignCurrencySymbol'],
      ),
      foreignCurrencyDecimalPlaces: serializer.fromJson<int?>(
        json['foreignCurrencyDecimalPlaces'],
      ),
      primaryCurrencyId: serializer.fromJson<String?>(
        json['primaryCurrencyId'],
      ),
      primaryCurrencyCode: serializer.fromJson<String?>(
        json['primaryCurrencyCode'],
      ),
      primaryCurrencySymbol: serializer.fromJson<String?>(
        json['primaryCurrencySymbol'],
      ),
      primaryCurrencyDecimalPlaces: serializer.fromJson<int?>(
        json['primaryCurrencyDecimalPlaces'],
      ),
      sourceId: serializer.fromJson<String?>(json['sourceId']),
      sourceName: serializer.fromJson<String?>(json['sourceName']),
      sourceType: serializer.fromJson<String?>(json['sourceType']),
      destinationId: serializer.fromJson<String?>(json['destinationId']),
      destinationName: serializer.fromJson<String?>(json['destinationName']),
      destinationType: serializer.fromJson<String?>(json['destinationType']),
      categoryId: serializer.fromJson<String?>(json['categoryId']),
      categoryName: serializer.fromJson<String?>(json['categoryName']),
      budgetId: serializer.fromJson<String?>(json['budgetId']),
      budgetName: serializer.fromJson<String?>(json['budgetName']),
      piggyBankId: serializer.fromJson<String?>(json['piggyBankId']),
      piggyBankName: serializer.fromJson<String?>(json['piggyBankName']),
      description: serializer.fromJson<String>(json['description']),
      notes: serializer.fromJson<String?>(json['notes']),
      tagsJson: serializer.fromJson<String?>(json['tagsJson']),
      reconciled: serializer.fromJson<bool>(json['reconciled']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      splitCount: serializer.fromJson<int>(json['splitCount']),
      syncState: serializer.fromJson<String>(json['syncState']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localId': serializer.toJson<String>(localId),
      'externalId': serializer.toJson<String?>(externalId),
      'remoteId': serializer.toJson<String?>(remoteId),
      'transactionJournalId': serializer.toJson<String?>(transactionJournalId),
      'type': serializer.toJson<String>(type),
      'date': serializer.toJson<DateTime>(date),
      'amountMinor': serializer.toJson<int>(amountMinor),
      'pcAmountMinor': serializer.toJson<int?>(pcAmountMinor),
      'foreignAmountMinor': serializer.toJson<int?>(foreignAmountMinor),
      'currencyId': serializer.toJson<String?>(currencyId),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'currencySymbol': serializer.toJson<String>(currencySymbol),
      'currencyDecimalPlaces': serializer.toJson<int>(currencyDecimalPlaces),
      'foreignCurrencyCode': serializer.toJson<String?>(foreignCurrencyCode),
      'foreignCurrencySymbol': serializer.toJson<String?>(
        foreignCurrencySymbol,
      ),
      'foreignCurrencyDecimalPlaces': serializer.toJson<int?>(
        foreignCurrencyDecimalPlaces,
      ),
      'primaryCurrencyId': serializer.toJson<String?>(primaryCurrencyId),
      'primaryCurrencyCode': serializer.toJson<String?>(primaryCurrencyCode),
      'primaryCurrencySymbol': serializer.toJson<String?>(
        primaryCurrencySymbol,
      ),
      'primaryCurrencyDecimalPlaces': serializer.toJson<int?>(
        primaryCurrencyDecimalPlaces,
      ),
      'sourceId': serializer.toJson<String?>(sourceId),
      'sourceName': serializer.toJson<String?>(sourceName),
      'sourceType': serializer.toJson<String?>(sourceType),
      'destinationId': serializer.toJson<String?>(destinationId),
      'destinationName': serializer.toJson<String?>(destinationName),
      'destinationType': serializer.toJson<String?>(destinationType),
      'categoryId': serializer.toJson<String?>(categoryId),
      'categoryName': serializer.toJson<String?>(categoryName),
      'budgetId': serializer.toJson<String?>(budgetId),
      'budgetName': serializer.toJson<String?>(budgetName),
      'piggyBankId': serializer.toJson<String?>(piggyBankId),
      'piggyBankName': serializer.toJson<String?>(piggyBankName),
      'description': serializer.toJson<String>(description),
      'notes': serializer.toJson<String?>(notes),
      'tagsJson': serializer.toJson<String?>(tagsJson),
      'reconciled': serializer.toJson<bool>(reconciled),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'splitCount': serializer.toJson<int>(splitCount),
      'syncState': serializer.toJson<String>(syncState),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Transaction copyWith({
    String? localId,
    Value<String?> externalId = const Value.absent(),
    Value<String?> remoteId = const Value.absent(),
    Value<String?> transactionJournalId = const Value.absent(),
    String? type,
    DateTime? date,
    int? amountMinor,
    Value<int?> pcAmountMinor = const Value.absent(),
    Value<int?> foreignAmountMinor = const Value.absent(),
    Value<String?> currencyId = const Value.absent(),
    String? currencyCode,
    String? currencySymbol,
    int? currencyDecimalPlaces,
    Value<String?> foreignCurrencyCode = const Value.absent(),
    Value<String?> foreignCurrencySymbol = const Value.absent(),
    Value<int?> foreignCurrencyDecimalPlaces = const Value.absent(),
    Value<String?> primaryCurrencyId = const Value.absent(),
    Value<String?> primaryCurrencyCode = const Value.absent(),
    Value<String?> primaryCurrencySymbol = const Value.absent(),
    Value<int?> primaryCurrencyDecimalPlaces = const Value.absent(),
    Value<String?> sourceId = const Value.absent(),
    Value<String?> sourceName = const Value.absent(),
    Value<String?> sourceType = const Value.absent(),
    Value<String?> destinationId = const Value.absent(),
    Value<String?> destinationName = const Value.absent(),
    Value<String?> destinationType = const Value.absent(),
    Value<String?> categoryId = const Value.absent(),
    Value<String?> categoryName = const Value.absent(),
    Value<String?> budgetId = const Value.absent(),
    Value<String?> budgetName = const Value.absent(),
    Value<String?> piggyBankId = const Value.absent(),
    Value<String?> piggyBankName = const Value.absent(),
    String? description,
    Value<String?> notes = const Value.absent(),
    Value<String?> tagsJson = const Value.absent(),
    bool? reconciled,
    bool? isDeleted,
    int? splitCount,
    String? syncState,
    Value<String?> lastError = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Transaction(
    localId: localId ?? this.localId,
    externalId: externalId.present ? externalId.value : this.externalId,
    remoteId: remoteId.present ? remoteId.value : this.remoteId,
    transactionJournalId: transactionJournalId.present
        ? transactionJournalId.value
        : this.transactionJournalId,
    type: type ?? this.type,
    date: date ?? this.date,
    amountMinor: amountMinor ?? this.amountMinor,
    pcAmountMinor: pcAmountMinor.present
        ? pcAmountMinor.value
        : this.pcAmountMinor,
    foreignAmountMinor: foreignAmountMinor.present
        ? foreignAmountMinor.value
        : this.foreignAmountMinor,
    currencyId: currencyId.present ? currencyId.value : this.currencyId,
    currencyCode: currencyCode ?? this.currencyCode,
    currencySymbol: currencySymbol ?? this.currencySymbol,
    currencyDecimalPlaces: currencyDecimalPlaces ?? this.currencyDecimalPlaces,
    foreignCurrencyCode: foreignCurrencyCode.present
        ? foreignCurrencyCode.value
        : this.foreignCurrencyCode,
    foreignCurrencySymbol: foreignCurrencySymbol.present
        ? foreignCurrencySymbol.value
        : this.foreignCurrencySymbol,
    foreignCurrencyDecimalPlaces: foreignCurrencyDecimalPlaces.present
        ? foreignCurrencyDecimalPlaces.value
        : this.foreignCurrencyDecimalPlaces,
    primaryCurrencyId: primaryCurrencyId.present
        ? primaryCurrencyId.value
        : this.primaryCurrencyId,
    primaryCurrencyCode: primaryCurrencyCode.present
        ? primaryCurrencyCode.value
        : this.primaryCurrencyCode,
    primaryCurrencySymbol: primaryCurrencySymbol.present
        ? primaryCurrencySymbol.value
        : this.primaryCurrencySymbol,
    primaryCurrencyDecimalPlaces: primaryCurrencyDecimalPlaces.present
        ? primaryCurrencyDecimalPlaces.value
        : this.primaryCurrencyDecimalPlaces,
    sourceId: sourceId.present ? sourceId.value : this.sourceId,
    sourceName: sourceName.present ? sourceName.value : this.sourceName,
    sourceType: sourceType.present ? sourceType.value : this.sourceType,
    destinationId: destinationId.present
        ? destinationId.value
        : this.destinationId,
    destinationName: destinationName.present
        ? destinationName.value
        : this.destinationName,
    destinationType: destinationType.present
        ? destinationType.value
        : this.destinationType,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    categoryName: categoryName.present ? categoryName.value : this.categoryName,
    budgetId: budgetId.present ? budgetId.value : this.budgetId,
    budgetName: budgetName.present ? budgetName.value : this.budgetName,
    piggyBankId: piggyBankId.present ? piggyBankId.value : this.piggyBankId,
    piggyBankName: piggyBankName.present
        ? piggyBankName.value
        : this.piggyBankName,
    description: description ?? this.description,
    notes: notes.present ? notes.value : this.notes,
    tagsJson: tagsJson.present ? tagsJson.value : this.tagsJson,
    reconciled: reconciled ?? this.reconciled,
    isDeleted: isDeleted ?? this.isDeleted,
    splitCount: splitCount ?? this.splitCount,
    syncState: syncState ?? this.syncState,
    lastError: lastError.present ? lastError.value : this.lastError,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Transaction copyWithCompanion(TransactionsCompanion data) {
    return Transaction(
      localId: data.localId.present ? data.localId.value : this.localId,
      externalId: data.externalId.present
          ? data.externalId.value
          : this.externalId,
      remoteId: data.remoteId.present ? data.remoteId.value : this.remoteId,
      transactionJournalId: data.transactionJournalId.present
          ? data.transactionJournalId.value
          : this.transactionJournalId,
      type: data.type.present ? data.type.value : this.type,
      date: data.date.present ? data.date.value : this.date,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      pcAmountMinor: data.pcAmountMinor.present
          ? data.pcAmountMinor.value
          : this.pcAmountMinor,
      foreignAmountMinor: data.foreignAmountMinor.present
          ? data.foreignAmountMinor.value
          : this.foreignAmountMinor,
      currencyId: data.currencyId.present
          ? data.currencyId.value
          : this.currencyId,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      currencySymbol: data.currencySymbol.present
          ? data.currencySymbol.value
          : this.currencySymbol,
      currencyDecimalPlaces: data.currencyDecimalPlaces.present
          ? data.currencyDecimalPlaces.value
          : this.currencyDecimalPlaces,
      foreignCurrencyCode: data.foreignCurrencyCode.present
          ? data.foreignCurrencyCode.value
          : this.foreignCurrencyCode,
      foreignCurrencySymbol: data.foreignCurrencySymbol.present
          ? data.foreignCurrencySymbol.value
          : this.foreignCurrencySymbol,
      foreignCurrencyDecimalPlaces: data.foreignCurrencyDecimalPlaces.present
          ? data.foreignCurrencyDecimalPlaces.value
          : this.foreignCurrencyDecimalPlaces,
      primaryCurrencyId: data.primaryCurrencyId.present
          ? data.primaryCurrencyId.value
          : this.primaryCurrencyId,
      primaryCurrencyCode: data.primaryCurrencyCode.present
          ? data.primaryCurrencyCode.value
          : this.primaryCurrencyCode,
      primaryCurrencySymbol: data.primaryCurrencySymbol.present
          ? data.primaryCurrencySymbol.value
          : this.primaryCurrencySymbol,
      primaryCurrencyDecimalPlaces: data.primaryCurrencyDecimalPlaces.present
          ? data.primaryCurrencyDecimalPlaces.value
          : this.primaryCurrencyDecimalPlaces,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      sourceName: data.sourceName.present
          ? data.sourceName.value
          : this.sourceName,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      destinationId: data.destinationId.present
          ? data.destinationId.value
          : this.destinationId,
      destinationName: data.destinationName.present
          ? data.destinationName.value
          : this.destinationName,
      destinationType: data.destinationType.present
          ? data.destinationType.value
          : this.destinationType,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      categoryName: data.categoryName.present
          ? data.categoryName.value
          : this.categoryName,
      budgetId: data.budgetId.present ? data.budgetId.value : this.budgetId,
      budgetName: data.budgetName.present
          ? data.budgetName.value
          : this.budgetName,
      piggyBankId: data.piggyBankId.present
          ? data.piggyBankId.value
          : this.piggyBankId,
      piggyBankName: data.piggyBankName.present
          ? data.piggyBankName.value
          : this.piggyBankName,
      description: data.description.present
          ? data.description.value
          : this.description,
      notes: data.notes.present ? data.notes.value : this.notes,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
      reconciled: data.reconciled.present
          ? data.reconciled.value
          : this.reconciled,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      splitCount: data.splitCount.present
          ? data.splitCount.value
          : this.splitCount,
      syncState: data.syncState.present ? data.syncState.value : this.syncState,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transaction(')
          ..write('localId: $localId, ')
          ..write('externalId: $externalId, ')
          ..write('remoteId: $remoteId, ')
          ..write('transactionJournalId: $transactionJournalId, ')
          ..write('type: $type, ')
          ..write('date: $date, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('pcAmountMinor: $pcAmountMinor, ')
          ..write('foreignAmountMinor: $foreignAmountMinor, ')
          ..write('currencyId: $currencyId, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('currencyDecimalPlaces: $currencyDecimalPlaces, ')
          ..write('foreignCurrencyCode: $foreignCurrencyCode, ')
          ..write('foreignCurrencySymbol: $foreignCurrencySymbol, ')
          ..write(
            'foreignCurrencyDecimalPlaces: $foreignCurrencyDecimalPlaces, ',
          )
          ..write('primaryCurrencyId: $primaryCurrencyId, ')
          ..write('primaryCurrencyCode: $primaryCurrencyCode, ')
          ..write('primaryCurrencySymbol: $primaryCurrencySymbol, ')
          ..write(
            'primaryCurrencyDecimalPlaces: $primaryCurrencyDecimalPlaces, ',
          )
          ..write('sourceId: $sourceId, ')
          ..write('sourceName: $sourceName, ')
          ..write('sourceType: $sourceType, ')
          ..write('destinationId: $destinationId, ')
          ..write('destinationName: $destinationName, ')
          ..write('destinationType: $destinationType, ')
          ..write('categoryId: $categoryId, ')
          ..write('categoryName: $categoryName, ')
          ..write('budgetId: $budgetId, ')
          ..write('budgetName: $budgetName, ')
          ..write('piggyBankId: $piggyBankId, ')
          ..write('piggyBankName: $piggyBankName, ')
          ..write('description: $description, ')
          ..write('notes: $notes, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('reconciled: $reconciled, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('splitCount: $splitCount, ')
          ..write('syncState: $syncState, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    localId,
    externalId,
    remoteId,
    transactionJournalId,
    type,
    date,
    amountMinor,
    pcAmountMinor,
    foreignAmountMinor,
    currencyId,
    currencyCode,
    currencySymbol,
    currencyDecimalPlaces,
    foreignCurrencyCode,
    foreignCurrencySymbol,
    foreignCurrencyDecimalPlaces,
    primaryCurrencyId,
    primaryCurrencyCode,
    primaryCurrencySymbol,
    primaryCurrencyDecimalPlaces,
    sourceId,
    sourceName,
    sourceType,
    destinationId,
    destinationName,
    destinationType,
    categoryId,
    categoryName,
    budgetId,
    budgetName,
    piggyBankId,
    piggyBankName,
    description,
    notes,
    tagsJson,
    reconciled,
    isDeleted,
    splitCount,
    syncState,
    lastError,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transaction &&
          other.localId == this.localId &&
          other.externalId == this.externalId &&
          other.remoteId == this.remoteId &&
          other.transactionJournalId == this.transactionJournalId &&
          other.type == this.type &&
          other.date == this.date &&
          other.amountMinor == this.amountMinor &&
          other.pcAmountMinor == this.pcAmountMinor &&
          other.foreignAmountMinor == this.foreignAmountMinor &&
          other.currencyId == this.currencyId &&
          other.currencyCode == this.currencyCode &&
          other.currencySymbol == this.currencySymbol &&
          other.currencyDecimalPlaces == this.currencyDecimalPlaces &&
          other.foreignCurrencyCode == this.foreignCurrencyCode &&
          other.foreignCurrencySymbol == this.foreignCurrencySymbol &&
          other.foreignCurrencyDecimalPlaces ==
              this.foreignCurrencyDecimalPlaces &&
          other.primaryCurrencyId == this.primaryCurrencyId &&
          other.primaryCurrencyCode == this.primaryCurrencyCode &&
          other.primaryCurrencySymbol == this.primaryCurrencySymbol &&
          other.primaryCurrencyDecimalPlaces ==
              this.primaryCurrencyDecimalPlaces &&
          other.sourceId == this.sourceId &&
          other.sourceName == this.sourceName &&
          other.sourceType == this.sourceType &&
          other.destinationId == this.destinationId &&
          other.destinationName == this.destinationName &&
          other.destinationType == this.destinationType &&
          other.categoryId == this.categoryId &&
          other.categoryName == this.categoryName &&
          other.budgetId == this.budgetId &&
          other.budgetName == this.budgetName &&
          other.piggyBankId == this.piggyBankId &&
          other.piggyBankName == this.piggyBankName &&
          other.description == this.description &&
          other.notes == this.notes &&
          other.tagsJson == this.tagsJson &&
          other.reconciled == this.reconciled &&
          other.isDeleted == this.isDeleted &&
          other.splitCount == this.splitCount &&
          other.syncState == this.syncState &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TransactionsCompanion extends UpdateCompanion<Transaction> {
  final Value<String> localId;
  final Value<String?> externalId;
  final Value<String?> remoteId;
  final Value<String?> transactionJournalId;
  final Value<String> type;
  final Value<DateTime> date;
  final Value<int> amountMinor;
  final Value<int?> pcAmountMinor;
  final Value<int?> foreignAmountMinor;
  final Value<String?> currencyId;
  final Value<String> currencyCode;
  final Value<String> currencySymbol;
  final Value<int> currencyDecimalPlaces;
  final Value<String?> foreignCurrencyCode;
  final Value<String?> foreignCurrencySymbol;
  final Value<int?> foreignCurrencyDecimalPlaces;
  final Value<String?> primaryCurrencyId;
  final Value<String?> primaryCurrencyCode;
  final Value<String?> primaryCurrencySymbol;
  final Value<int?> primaryCurrencyDecimalPlaces;
  final Value<String?> sourceId;
  final Value<String?> sourceName;
  final Value<String?> sourceType;
  final Value<String?> destinationId;
  final Value<String?> destinationName;
  final Value<String?> destinationType;
  final Value<String?> categoryId;
  final Value<String?> categoryName;
  final Value<String?> budgetId;
  final Value<String?> budgetName;
  final Value<String?> piggyBankId;
  final Value<String?> piggyBankName;
  final Value<String> description;
  final Value<String?> notes;
  final Value<String?> tagsJson;
  final Value<bool> reconciled;
  final Value<bool> isDeleted;
  final Value<int> splitCount;
  final Value<String> syncState;
  final Value<String?> lastError;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const TransactionsCompanion({
    this.localId = const Value.absent(),
    this.externalId = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.transactionJournalId = const Value.absent(),
    this.type = const Value.absent(),
    this.date = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.pcAmountMinor = const Value.absent(),
    this.foreignAmountMinor = const Value.absent(),
    this.currencyId = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.currencySymbol = const Value.absent(),
    this.currencyDecimalPlaces = const Value.absent(),
    this.foreignCurrencyCode = const Value.absent(),
    this.foreignCurrencySymbol = const Value.absent(),
    this.foreignCurrencyDecimalPlaces = const Value.absent(),
    this.primaryCurrencyId = const Value.absent(),
    this.primaryCurrencyCode = const Value.absent(),
    this.primaryCurrencySymbol = const Value.absent(),
    this.primaryCurrencyDecimalPlaces = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.sourceName = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.destinationId = const Value.absent(),
    this.destinationName = const Value.absent(),
    this.destinationType = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.categoryName = const Value.absent(),
    this.budgetId = const Value.absent(),
    this.budgetName = const Value.absent(),
    this.piggyBankId = const Value.absent(),
    this.piggyBankName = const Value.absent(),
    this.description = const Value.absent(),
    this.notes = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.reconciled = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.splitCount = const Value.absent(),
    this.syncState = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransactionsCompanion.insert({
    required String localId,
    this.externalId = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.transactionJournalId = const Value.absent(),
    required String type,
    required DateTime date,
    required int amountMinor,
    this.pcAmountMinor = const Value.absent(),
    this.foreignAmountMinor = const Value.absent(),
    this.currencyId = const Value.absent(),
    required String currencyCode,
    required String currencySymbol,
    this.currencyDecimalPlaces = const Value.absent(),
    this.foreignCurrencyCode = const Value.absent(),
    this.foreignCurrencySymbol = const Value.absent(),
    this.foreignCurrencyDecimalPlaces = const Value.absent(),
    this.primaryCurrencyId = const Value.absent(),
    this.primaryCurrencyCode = const Value.absent(),
    this.primaryCurrencySymbol = const Value.absent(),
    this.primaryCurrencyDecimalPlaces = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.sourceName = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.destinationId = const Value.absent(),
    this.destinationName = const Value.absent(),
    this.destinationType = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.categoryName = const Value.absent(),
    this.budgetId = const Value.absent(),
    this.budgetName = const Value.absent(),
    this.piggyBankId = const Value.absent(),
    this.piggyBankName = const Value.absent(),
    required String description,
    this.notes = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.reconciled = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.splitCount = const Value.absent(),
    this.syncState = const Value.absent(),
    this.lastError = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : localId = Value(localId),
       type = Value(type),
       date = Value(date),
       amountMinor = Value(amountMinor),
       currencyCode = Value(currencyCode),
       currencySymbol = Value(currencySymbol),
       description = Value(description),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Transaction> custom({
    Expression<String>? localId,
    Expression<String>? externalId,
    Expression<String>? remoteId,
    Expression<String>? transactionJournalId,
    Expression<String>? type,
    Expression<DateTime>? date,
    Expression<int>? amountMinor,
    Expression<int>? pcAmountMinor,
    Expression<int>? foreignAmountMinor,
    Expression<String>? currencyId,
    Expression<String>? currencyCode,
    Expression<String>? currencySymbol,
    Expression<int>? currencyDecimalPlaces,
    Expression<String>? foreignCurrencyCode,
    Expression<String>? foreignCurrencySymbol,
    Expression<int>? foreignCurrencyDecimalPlaces,
    Expression<String>? primaryCurrencyId,
    Expression<String>? primaryCurrencyCode,
    Expression<String>? primaryCurrencySymbol,
    Expression<int>? primaryCurrencyDecimalPlaces,
    Expression<String>? sourceId,
    Expression<String>? sourceName,
    Expression<String>? sourceType,
    Expression<String>? destinationId,
    Expression<String>? destinationName,
    Expression<String>? destinationType,
    Expression<String>? categoryId,
    Expression<String>? categoryName,
    Expression<String>? budgetId,
    Expression<String>? budgetName,
    Expression<String>? piggyBankId,
    Expression<String>? piggyBankName,
    Expression<String>? description,
    Expression<String>? notes,
    Expression<String>? tagsJson,
    Expression<bool>? reconciled,
    Expression<bool>? isDeleted,
    Expression<int>? splitCount,
    Expression<String>? syncState,
    Expression<String>? lastError,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (localId != null) 'local_id': localId,
      if (externalId != null) 'external_id': externalId,
      if (remoteId != null) 'remote_id': remoteId,
      if (transactionJournalId != null)
        'transaction_journal_id': transactionJournalId,
      if (type != null) 'type': type,
      if (date != null) 'date': date,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (pcAmountMinor != null) 'pc_amount_minor': pcAmountMinor,
      if (foreignAmountMinor != null)
        'foreign_amount_minor': foreignAmountMinor,
      if (currencyId != null) 'currency_id': currencyId,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (currencySymbol != null) 'currency_symbol': currencySymbol,
      if (currencyDecimalPlaces != null)
        'currency_decimal_places': currencyDecimalPlaces,
      if (foreignCurrencyCode != null)
        'foreign_currency_code': foreignCurrencyCode,
      if (foreignCurrencySymbol != null)
        'foreign_currency_symbol': foreignCurrencySymbol,
      if (foreignCurrencyDecimalPlaces != null)
        'foreign_currency_decimal_places': foreignCurrencyDecimalPlaces,
      if (primaryCurrencyId != null) 'primary_currency_id': primaryCurrencyId,
      if (primaryCurrencyCode != null)
        'primary_currency_code': primaryCurrencyCode,
      if (primaryCurrencySymbol != null)
        'primary_currency_symbol': primaryCurrencySymbol,
      if (primaryCurrencyDecimalPlaces != null)
        'primary_currency_decimal_places': primaryCurrencyDecimalPlaces,
      if (sourceId != null) 'source_id': sourceId,
      if (sourceName != null) 'source_name': sourceName,
      if (sourceType != null) 'source_type': sourceType,
      if (destinationId != null) 'destination_id': destinationId,
      if (destinationName != null) 'destination_name': destinationName,
      if (destinationType != null) 'destination_type': destinationType,
      if (categoryId != null) 'category_id': categoryId,
      if (categoryName != null) 'category_name': categoryName,
      if (budgetId != null) 'budget_id': budgetId,
      if (budgetName != null) 'budget_name': budgetName,
      if (piggyBankId != null) 'piggy_bank_id': piggyBankId,
      if (piggyBankName != null) 'piggy_bank_name': piggyBankName,
      if (description != null) 'description': description,
      if (notes != null) 'notes': notes,
      if (tagsJson != null) 'tags_json': tagsJson,
      if (reconciled != null) 'reconciled': reconciled,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (splitCount != null) 'split_count': splitCount,
      if (syncState != null) 'sync_state': syncState,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransactionsCompanion copyWith({
    Value<String>? localId,
    Value<String?>? externalId,
    Value<String?>? remoteId,
    Value<String?>? transactionJournalId,
    Value<String>? type,
    Value<DateTime>? date,
    Value<int>? amountMinor,
    Value<int?>? pcAmountMinor,
    Value<int?>? foreignAmountMinor,
    Value<String?>? currencyId,
    Value<String>? currencyCode,
    Value<String>? currencySymbol,
    Value<int>? currencyDecimalPlaces,
    Value<String?>? foreignCurrencyCode,
    Value<String?>? foreignCurrencySymbol,
    Value<int?>? foreignCurrencyDecimalPlaces,
    Value<String?>? primaryCurrencyId,
    Value<String?>? primaryCurrencyCode,
    Value<String?>? primaryCurrencySymbol,
    Value<int?>? primaryCurrencyDecimalPlaces,
    Value<String?>? sourceId,
    Value<String?>? sourceName,
    Value<String?>? sourceType,
    Value<String?>? destinationId,
    Value<String?>? destinationName,
    Value<String?>? destinationType,
    Value<String?>? categoryId,
    Value<String?>? categoryName,
    Value<String?>? budgetId,
    Value<String?>? budgetName,
    Value<String?>? piggyBankId,
    Value<String?>? piggyBankName,
    Value<String>? description,
    Value<String?>? notes,
    Value<String?>? tagsJson,
    Value<bool>? reconciled,
    Value<bool>? isDeleted,
    Value<int>? splitCount,
    Value<String>? syncState,
    Value<String?>? lastError,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return TransactionsCompanion(
      localId: localId ?? this.localId,
      externalId: externalId ?? this.externalId,
      remoteId: remoteId ?? this.remoteId,
      transactionJournalId: transactionJournalId ?? this.transactionJournalId,
      type: type ?? this.type,
      date: date ?? this.date,
      amountMinor: amountMinor ?? this.amountMinor,
      pcAmountMinor: pcAmountMinor ?? this.pcAmountMinor,
      foreignAmountMinor: foreignAmountMinor ?? this.foreignAmountMinor,
      currencyId: currencyId ?? this.currencyId,
      currencyCode: currencyCode ?? this.currencyCode,
      currencySymbol: currencySymbol ?? this.currencySymbol,
      currencyDecimalPlaces:
          currencyDecimalPlaces ?? this.currencyDecimalPlaces,
      foreignCurrencyCode: foreignCurrencyCode ?? this.foreignCurrencyCode,
      foreignCurrencySymbol:
          foreignCurrencySymbol ?? this.foreignCurrencySymbol,
      foreignCurrencyDecimalPlaces:
          foreignCurrencyDecimalPlaces ?? this.foreignCurrencyDecimalPlaces,
      primaryCurrencyId: primaryCurrencyId ?? this.primaryCurrencyId,
      primaryCurrencyCode: primaryCurrencyCode ?? this.primaryCurrencyCode,
      primaryCurrencySymbol:
          primaryCurrencySymbol ?? this.primaryCurrencySymbol,
      primaryCurrencyDecimalPlaces:
          primaryCurrencyDecimalPlaces ?? this.primaryCurrencyDecimalPlaces,
      sourceId: sourceId ?? this.sourceId,
      sourceName: sourceName ?? this.sourceName,
      sourceType: sourceType ?? this.sourceType,
      destinationId: destinationId ?? this.destinationId,
      destinationName: destinationName ?? this.destinationName,
      destinationType: destinationType ?? this.destinationType,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      budgetId: budgetId ?? this.budgetId,
      budgetName: budgetName ?? this.budgetName,
      piggyBankId: piggyBankId ?? this.piggyBankId,
      piggyBankName: piggyBankName ?? this.piggyBankName,
      description: description ?? this.description,
      notes: notes ?? this.notes,
      tagsJson: tagsJson ?? this.tagsJson,
      reconciled: reconciled ?? this.reconciled,
      isDeleted: isDeleted ?? this.isDeleted,
      splitCount: splitCount ?? this.splitCount,
      syncState: syncState ?? this.syncState,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localId.present) {
      map['local_id'] = Variable<String>(localId.value);
    }
    if (externalId.present) {
      map['external_id'] = Variable<String>(externalId.value);
    }
    if (remoteId.present) {
      map['remote_id'] = Variable<String>(remoteId.value);
    }
    if (transactionJournalId.present) {
      map['transaction_journal_id'] = Variable<String>(
        transactionJournalId.value,
      );
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (pcAmountMinor.present) {
      map['pc_amount_minor'] = Variable<int>(pcAmountMinor.value);
    }
    if (foreignAmountMinor.present) {
      map['foreign_amount_minor'] = Variable<int>(foreignAmountMinor.value);
    }
    if (currencyId.present) {
      map['currency_id'] = Variable<String>(currencyId.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (currencySymbol.present) {
      map['currency_symbol'] = Variable<String>(currencySymbol.value);
    }
    if (currencyDecimalPlaces.present) {
      map['currency_decimal_places'] = Variable<int>(
        currencyDecimalPlaces.value,
      );
    }
    if (foreignCurrencyCode.present) {
      map['foreign_currency_code'] = Variable<String>(
        foreignCurrencyCode.value,
      );
    }
    if (foreignCurrencySymbol.present) {
      map['foreign_currency_symbol'] = Variable<String>(
        foreignCurrencySymbol.value,
      );
    }
    if (foreignCurrencyDecimalPlaces.present) {
      map['foreign_currency_decimal_places'] = Variable<int>(
        foreignCurrencyDecimalPlaces.value,
      );
    }
    if (primaryCurrencyId.present) {
      map['primary_currency_id'] = Variable<String>(primaryCurrencyId.value);
    }
    if (primaryCurrencyCode.present) {
      map['primary_currency_code'] = Variable<String>(
        primaryCurrencyCode.value,
      );
    }
    if (primaryCurrencySymbol.present) {
      map['primary_currency_symbol'] = Variable<String>(
        primaryCurrencySymbol.value,
      );
    }
    if (primaryCurrencyDecimalPlaces.present) {
      map['primary_currency_decimal_places'] = Variable<int>(
        primaryCurrencyDecimalPlaces.value,
      );
    }
    if (sourceId.present) {
      map['source_id'] = Variable<String>(sourceId.value);
    }
    if (sourceName.present) {
      map['source_name'] = Variable<String>(sourceName.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (destinationId.present) {
      map['destination_id'] = Variable<String>(destinationId.value);
    }
    if (destinationName.present) {
      map['destination_name'] = Variable<String>(destinationName.value);
    }
    if (destinationType.present) {
      map['destination_type'] = Variable<String>(destinationType.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (categoryName.present) {
      map['category_name'] = Variable<String>(categoryName.value);
    }
    if (budgetId.present) {
      map['budget_id'] = Variable<String>(budgetId.value);
    }
    if (budgetName.present) {
      map['budget_name'] = Variable<String>(budgetName.value);
    }
    if (piggyBankId.present) {
      map['piggy_bank_id'] = Variable<String>(piggyBankId.value);
    }
    if (piggyBankName.present) {
      map['piggy_bank_name'] = Variable<String>(piggyBankName.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(tagsJson.value);
    }
    if (reconciled.present) {
      map['reconciled'] = Variable<bool>(reconciled.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (splitCount.present) {
      map['split_count'] = Variable<int>(splitCount.value);
    }
    if (syncState.present) {
      map['sync_state'] = Variable<String>(syncState.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('localId: $localId, ')
          ..write('externalId: $externalId, ')
          ..write('remoteId: $remoteId, ')
          ..write('transactionJournalId: $transactionJournalId, ')
          ..write('type: $type, ')
          ..write('date: $date, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('pcAmountMinor: $pcAmountMinor, ')
          ..write('foreignAmountMinor: $foreignAmountMinor, ')
          ..write('currencyId: $currencyId, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('currencyDecimalPlaces: $currencyDecimalPlaces, ')
          ..write('foreignCurrencyCode: $foreignCurrencyCode, ')
          ..write('foreignCurrencySymbol: $foreignCurrencySymbol, ')
          ..write(
            'foreignCurrencyDecimalPlaces: $foreignCurrencyDecimalPlaces, ',
          )
          ..write('primaryCurrencyId: $primaryCurrencyId, ')
          ..write('primaryCurrencyCode: $primaryCurrencyCode, ')
          ..write('primaryCurrencySymbol: $primaryCurrencySymbol, ')
          ..write(
            'primaryCurrencyDecimalPlaces: $primaryCurrencyDecimalPlaces, ',
          )
          ..write('sourceId: $sourceId, ')
          ..write('sourceName: $sourceName, ')
          ..write('sourceType: $sourceType, ')
          ..write('destinationId: $destinationId, ')
          ..write('destinationName: $destinationName, ')
          ..write('destinationType: $destinationType, ')
          ..write('categoryId: $categoryId, ')
          ..write('categoryName: $categoryName, ')
          ..write('budgetId: $budgetId, ')
          ..write('budgetName: $budgetName, ')
          ..write('piggyBankId: $piggyBankId, ')
          ..write('piggyBankName: $piggyBankName, ')
          ..write('description: $description, ')
          ..write('notes: $notes, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('reconciled: $reconciled, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('splitCount: $splitCount, ')
          ..write('syncState: $syncState, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueTable extends SyncQueue
    with TableInfo<$SyncQueueTable, SyncQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityLocalIdMeta = const VerificationMeta(
    'entityLocalId',
  );
  @override
  late final GeneratedColumn<String> entityLocalId = GeneratedColumn<String>(
    'entity_local_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastStatusCodeMeta = const VerificationMeta(
    'lastStatusCode',
  );
  @override
  late final GeneratedColumn<int> lastStatusCode = GeneratedColumn<int>(
    'last_status_code',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _externalIdMeta = const VerificationMeta(
    'externalId',
  );
  @override
  late final GeneratedColumn<String> externalId = GeneratedColumn<String>(
    'external_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteIdMeta = const VerificationMeta(
    'remoteId',
  );
  @override
  late final GeneratedColumn<String> remoteId = GeneratedColumn<String>(
    'remote_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transactionJournalIdMeta =
      const VerificationMeta('transactionJournalId');
  @override
  late final GeneratedColumn<String> transactionJournalId =
      GeneratedColumn<String>(
        'transaction_journal_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextRetryAtMeta = const VerificationMeta(
    'nextRetryAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextRetryAt = GeneratedColumn<DateTime>(
    'next_retry_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entityType,
    entityLocalId,
    operation,
    payloadJson,
    status,
    attempts,
    lastError,
    lastStatusCode,
    externalId,
    remoteId,
    transactionJournalId,
    createdAt,
    updatedAt,
    nextRetryAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncQueueData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_local_id')) {
      context.handle(
        _entityLocalIdMeta,
        entityLocalId.isAcceptableOrUnknown(
          data['entity_local_id']!,
          _entityLocalIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_entityLocalIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('last_status_code')) {
      context.handle(
        _lastStatusCodeMeta,
        lastStatusCode.isAcceptableOrUnknown(
          data['last_status_code']!,
          _lastStatusCodeMeta,
        ),
      );
    }
    if (data.containsKey('external_id')) {
      context.handle(
        _externalIdMeta,
        externalId.isAcceptableOrUnknown(data['external_id']!, _externalIdMeta),
      );
    }
    if (data.containsKey('remote_id')) {
      context.handle(
        _remoteIdMeta,
        remoteId.isAcceptableOrUnknown(data['remote_id']!, _remoteIdMeta),
      );
    }
    if (data.containsKey('transaction_journal_id')) {
      context.handle(
        _transactionJournalIdMeta,
        transactionJournalId.isAcceptableOrUnknown(
          data['transaction_journal_id']!,
          _transactionJournalIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('next_retry_at')) {
      context.handle(
        _nextRetryAtMeta,
        nextRetryAt.isAcceptableOrUnknown(
          data['next_retry_at']!,
          _nextRetryAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityLocalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_local_id'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      lastStatusCode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_status_code'],
      ),
      externalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}external_id'],
      ),
      remoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_id'],
      ),
      transactionJournalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_journal_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      nextRetryAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_retry_at'],
      ),
    );
  }

  @override
  $SyncQueueTable createAlias(String alias) {
    return $SyncQueueTable(attachedDatabase, alias);
  }
}

class SyncQueueData extends DataClass implements Insertable<SyncQueueData> {
  final String id;
  final String entityType;
  final String entityLocalId;
  final String operation;
  final String payloadJson;
  final String status;
  final int attempts;
  final String? lastError;
  final int? lastStatusCode;
  final String? externalId;
  final String? remoteId;
  final String? transactionJournalId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? nextRetryAt;
  const SyncQueueData({
    required this.id,
    required this.entityType,
    required this.entityLocalId,
    required this.operation,
    required this.payloadJson,
    required this.status,
    required this.attempts,
    this.lastError,
    this.lastStatusCode,
    this.externalId,
    this.remoteId,
    this.transactionJournalId,
    required this.createdAt,
    required this.updatedAt,
    this.nextRetryAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_local_id'] = Variable<String>(entityLocalId);
    map['operation'] = Variable<String>(operation);
    map['payload_json'] = Variable<String>(payloadJson);
    map['status'] = Variable<String>(status);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    if (!nullToAbsent || lastStatusCode != null) {
      map['last_status_code'] = Variable<int>(lastStatusCode);
    }
    if (!nullToAbsent || externalId != null) {
      map['external_id'] = Variable<String>(externalId);
    }
    if (!nullToAbsent || remoteId != null) {
      map['remote_id'] = Variable<String>(remoteId);
    }
    if (!nullToAbsent || transactionJournalId != null) {
      map['transaction_journal_id'] = Variable<String>(transactionJournalId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || nextRetryAt != null) {
      map['next_retry_at'] = Variable<DateTime>(nextRetryAt);
    }
    return map;
  }

  SyncQueueCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueCompanion(
      id: Value(id),
      entityType: Value(entityType),
      entityLocalId: Value(entityLocalId),
      operation: Value(operation),
      payloadJson: Value(payloadJson),
      status: Value(status),
      attempts: Value(attempts),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      lastStatusCode: lastStatusCode == null && nullToAbsent
          ? const Value.absent()
          : Value(lastStatusCode),
      externalId: externalId == null && nullToAbsent
          ? const Value.absent()
          : Value(externalId),
      remoteId: remoteId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteId),
      transactionJournalId: transactionJournalId == null && nullToAbsent
          ? const Value.absent()
          : Value(transactionJournalId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      nextRetryAt: nextRetryAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextRetryAt),
    );
  }

  factory SyncQueueData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueData(
      id: serializer.fromJson<String>(json['id']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityLocalId: serializer.fromJson<String>(json['entityLocalId']),
      operation: serializer.fromJson<String>(json['operation']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      status: serializer.fromJson<String>(json['status']),
      attempts: serializer.fromJson<int>(json['attempts']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      lastStatusCode: serializer.fromJson<int?>(json['lastStatusCode']),
      externalId: serializer.fromJson<String?>(json['externalId']),
      remoteId: serializer.fromJson<String?>(json['remoteId']),
      transactionJournalId: serializer.fromJson<String?>(
        json['transactionJournalId'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      nextRetryAt: serializer.fromJson<DateTime?>(json['nextRetryAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'entityType': serializer.toJson<String>(entityType),
      'entityLocalId': serializer.toJson<String>(entityLocalId),
      'operation': serializer.toJson<String>(operation),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'status': serializer.toJson<String>(status),
      'attempts': serializer.toJson<int>(attempts),
      'lastError': serializer.toJson<String?>(lastError),
      'lastStatusCode': serializer.toJson<int?>(lastStatusCode),
      'externalId': serializer.toJson<String?>(externalId),
      'remoteId': serializer.toJson<String?>(remoteId),
      'transactionJournalId': serializer.toJson<String?>(transactionJournalId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'nextRetryAt': serializer.toJson<DateTime?>(nextRetryAt),
    };
  }

  SyncQueueData copyWith({
    String? id,
    String? entityType,
    String? entityLocalId,
    String? operation,
    String? payloadJson,
    String? status,
    int? attempts,
    Value<String?> lastError = const Value.absent(),
    Value<int?> lastStatusCode = const Value.absent(),
    Value<String?> externalId = const Value.absent(),
    Value<String?> remoteId = const Value.absent(),
    Value<String?> transactionJournalId = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> nextRetryAt = const Value.absent(),
  }) => SyncQueueData(
    id: id ?? this.id,
    entityType: entityType ?? this.entityType,
    entityLocalId: entityLocalId ?? this.entityLocalId,
    operation: operation ?? this.operation,
    payloadJson: payloadJson ?? this.payloadJson,
    status: status ?? this.status,
    attempts: attempts ?? this.attempts,
    lastError: lastError.present ? lastError.value : this.lastError,
    lastStatusCode: lastStatusCode.present
        ? lastStatusCode.value
        : this.lastStatusCode,
    externalId: externalId.present ? externalId.value : this.externalId,
    remoteId: remoteId.present ? remoteId.value : this.remoteId,
    transactionJournalId: transactionJournalId.present
        ? transactionJournalId.value
        : this.transactionJournalId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    nextRetryAt: nextRetryAt.present ? nextRetryAt.value : this.nextRetryAt,
  );
  SyncQueueData copyWithCompanion(SyncQueueCompanion data) {
    return SyncQueueData(
      id: data.id.present ? data.id.value : this.id,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityLocalId: data.entityLocalId.present
          ? data.entityLocalId.value
          : this.entityLocalId,
      operation: data.operation.present ? data.operation.value : this.operation,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      status: data.status.present ? data.status.value : this.status,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      lastStatusCode: data.lastStatusCode.present
          ? data.lastStatusCode.value
          : this.lastStatusCode,
      externalId: data.externalId.present
          ? data.externalId.value
          : this.externalId,
      remoteId: data.remoteId.present ? data.remoteId.value : this.remoteId,
      transactionJournalId: data.transactionJournalId.present
          ? data.transactionJournalId.value
          : this.transactionJournalId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      nextRetryAt: data.nextRetryAt.present
          ? data.nextRetryAt.value
          : this.nextRetryAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueData(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityLocalId: $entityLocalId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('status: $status, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('lastStatusCode: $lastStatusCode, ')
          ..write('externalId: $externalId, ')
          ..write('remoteId: $remoteId, ')
          ..write('transactionJournalId: $transactionJournalId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('nextRetryAt: $nextRetryAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entityType,
    entityLocalId,
    operation,
    payloadJson,
    status,
    attempts,
    lastError,
    lastStatusCode,
    externalId,
    remoteId,
    transactionJournalId,
    createdAt,
    updatedAt,
    nextRetryAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueData &&
          other.id == this.id &&
          other.entityType == this.entityType &&
          other.entityLocalId == this.entityLocalId &&
          other.operation == this.operation &&
          other.payloadJson == this.payloadJson &&
          other.status == this.status &&
          other.attempts == this.attempts &&
          other.lastError == this.lastError &&
          other.lastStatusCode == this.lastStatusCode &&
          other.externalId == this.externalId &&
          other.remoteId == this.remoteId &&
          other.transactionJournalId == this.transactionJournalId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.nextRetryAt == this.nextRetryAt);
}

class SyncQueueCompanion extends UpdateCompanion<SyncQueueData> {
  final Value<String> id;
  final Value<String> entityType;
  final Value<String> entityLocalId;
  final Value<String> operation;
  final Value<String> payloadJson;
  final Value<String> status;
  final Value<int> attempts;
  final Value<String?> lastError;
  final Value<int?> lastStatusCode;
  final Value<String?> externalId;
  final Value<String?> remoteId;
  final Value<String?> transactionJournalId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> nextRetryAt;
  final Value<int> rowid;
  const SyncQueueCompanion({
    this.id = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityLocalId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.status = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.lastStatusCode = const Value.absent(),
    this.externalId = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.transactionJournalId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncQueueCompanion.insert({
    required String id,
    required String entityType,
    required String entityLocalId,
    required String operation,
    required String payloadJson,
    this.status = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.lastStatusCode = const Value.absent(),
    this.externalId = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.transactionJournalId = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.nextRetryAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       entityType = Value(entityType),
       entityLocalId = Value(entityLocalId),
       operation = Value(operation),
       payloadJson = Value(payloadJson),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SyncQueueData> custom({
    Expression<String>? id,
    Expression<String>? entityType,
    Expression<String>? entityLocalId,
    Expression<String>? operation,
    Expression<String>? payloadJson,
    Expression<String>? status,
    Expression<int>? attempts,
    Expression<String>? lastError,
    Expression<int>? lastStatusCode,
    Expression<String>? externalId,
    Expression<String>? remoteId,
    Expression<String>? transactionJournalId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? nextRetryAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityType != null) 'entity_type': entityType,
      if (entityLocalId != null) 'entity_local_id': entityLocalId,
      if (operation != null) 'operation': operation,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (status != null) 'status': status,
      if (attempts != null) 'attempts': attempts,
      if (lastError != null) 'last_error': lastError,
      if (lastStatusCode != null) 'last_status_code': lastStatusCode,
      if (externalId != null) 'external_id': externalId,
      if (remoteId != null) 'remote_id': remoteId,
      if (transactionJournalId != null)
        'transaction_journal_id': transactionJournalId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (nextRetryAt != null) 'next_retry_at': nextRetryAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncQueueCompanion copyWith({
    Value<String>? id,
    Value<String>? entityType,
    Value<String>? entityLocalId,
    Value<String>? operation,
    Value<String>? payloadJson,
    Value<String>? status,
    Value<int>? attempts,
    Value<String?>? lastError,
    Value<int?>? lastStatusCode,
    Value<String?>? externalId,
    Value<String?>? remoteId,
    Value<String?>? transactionJournalId,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? nextRetryAt,
    Value<int>? rowid,
  }) {
    return SyncQueueCompanion(
      id: id ?? this.id,
      entityType: entityType ?? this.entityType,
      entityLocalId: entityLocalId ?? this.entityLocalId,
      operation: operation ?? this.operation,
      payloadJson: payloadJson ?? this.payloadJson,
      status: status ?? this.status,
      attempts: attempts ?? this.attempts,
      lastError: lastError ?? this.lastError,
      lastStatusCode: lastStatusCode ?? this.lastStatusCode,
      externalId: externalId ?? this.externalId,
      remoteId: remoteId ?? this.remoteId,
      transactionJournalId: transactionJournalId ?? this.transactionJournalId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      nextRetryAt: nextRetryAt ?? this.nextRetryAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityLocalId.present) {
      map['entity_local_id'] = Variable<String>(entityLocalId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (lastStatusCode.present) {
      map['last_status_code'] = Variable<int>(lastStatusCode.value);
    }
    if (externalId.present) {
      map['external_id'] = Variable<String>(externalId.value);
    }
    if (remoteId.present) {
      map['remote_id'] = Variable<String>(remoteId.value);
    }
    if (transactionJournalId.present) {
      map['transaction_journal_id'] = Variable<String>(
        transactionJournalId.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (nextRetryAt.present) {
      map['next_retry_at'] = Variable<DateTime>(nextRetryAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueCompanion(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityLocalId: $entityLocalId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('status: $status, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('lastStatusCode: $lastStatusCode, ')
          ..write('externalId: $externalId, ')
          ..write('remoteId: $remoteId, ')
          ..write('transactionJournalId: $transactionJournalId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final String key;
  final String value;
  final DateTime updatedAt;
  const AppSetting({
    required this.key,
    required this.value,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      key: Value(key),
      value: Value(value),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AppSetting copyWith({String? key, String? value, DateTime? updatedAt}) =>
      AppSetting(
        key: key ?? this.key,
        value: value ?? this.value,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.key == this.key &&
          other.value == this.value &&
          other.updatedAt == this.updatedAt);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<String> key;
  final Value<String> value;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String key,
    required String value,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value),
       updatedAt = Value(updatedAt);
  static Insertable<AppSetting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CurrenciesTable currencies = $CurrenciesTable(this);
  late final $AccountsTable accounts = $AccountsTable(this);
  late final $AccountMetaTable accountMeta = $AccountMetaTable(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $BudgetsTable budgets = $BudgetsTable(this);
  late final $BudgetLimitsTable budgetLimits = $BudgetLimitsTable(this);
  late final $BillsTable bills = $BillsTable(this);
  late final $PiggyBanksTable piggyBanks = $PiggyBanksTable(this);
  late final $TagsTable tags = $TagsTable(this);
  late final $JournalLinksTable journalLinks = $JournalLinksTable(this);
  late final $AttachmentsTable attachments = $AttachmentsTable(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $SyncQueueTable syncQueue = $SyncQueueTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    currencies,
    accounts,
    accountMeta,
    categories,
    budgets,
    budgetLimits,
    bills,
    piggyBanks,
    tags,
    journalLinks,
    attachments,
    transactions,
    syncQueue,
    appSettings,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accounts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('account_meta', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$CurrenciesTableCreateCompanionBuilder = CurrenciesCompanion Function({
  required String id,
  required String code,
  required String name,
  required String symbol,
  Value<int> decimalPlaces,
  Value<bool> enabled,
  Value<bool> isPrimary,
  Value<String?> updatedAt,
  Value<int> rowid,
});
typedef $$CurrenciesTableUpdateCompanionBuilder = CurrenciesCompanion Function({
  Value<String> id,
  Value<String> code,
  Value<String> name,
  Value<String> symbol,
  Value<int> decimalPlaces,
  Value<bool> enabled,
  Value<bool> isPrimary,
  Value<String?> updatedAt,
  Value<int> rowid,
});

class $$CurrenciesTableFilterComposer
    extends Composer<_$AppDatabase, $CurrenciesTable> {
  $$CurrenciesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get decimalPlaces => $composableBuilder(
    column: $table.decimalPlaces,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPrimary => $composableBuilder(
    column: $table.isPrimary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CurrenciesTableOrderingComposer
    extends Composer<_$AppDatabase, $CurrenciesTable> {
  $$CurrenciesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get decimalPlaces => $composableBuilder(
    column: $table.decimalPlaces,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPrimary => $composableBuilder(
    column: $table.isPrimary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CurrenciesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CurrenciesTable> {
  $$CurrenciesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get symbol =>
      $composableBuilder(column: $table.symbol, builder: (column) => column);

  GeneratedColumn<int> get decimalPlaces => $composableBuilder(
    column: $table.decimalPlaces,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<bool> get isPrimary =>
      $composableBuilder(column: $table.isPrimary, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CurrenciesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CurrenciesTable,
          Currency,
          $$CurrenciesTableFilterComposer,
          $$CurrenciesTableOrderingComposer,
          $$CurrenciesTableAnnotationComposer,
          $$CurrenciesTableCreateCompanionBuilder,
          $$CurrenciesTableUpdateCompanionBuilder,
          (Currency, BaseReferences<_$AppDatabase, $CurrenciesTable, Currency>),
          Currency,
          PrefetchHooks Function()
        > {
  $$CurrenciesTableTableManager(_$AppDatabase db, $CurrenciesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CurrenciesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CurrenciesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CurrenciesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> symbol = const Value.absent(),
                Value<int> decimalPlaces = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<bool> isPrimary = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CurrenciesCompanion(
                id: id,
                code: code,
                name: name,
                symbol: symbol,
                decimalPlaces: decimalPlaces,
                enabled: enabled,
                isPrimary: isPrimary,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String code,
                required String name,
                required String symbol,
                Value<int> decimalPlaces = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<bool> isPrimary = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CurrenciesCompanion.insert(
                id: id,
                code: code,
                name: name,
                symbol: symbol,
                decimalPlaces: decimalPlaces,
                enabled: enabled,
                isPrimary: isPrimary,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CurrenciesTable, Currency>(table),
                  BaseReferences<_$AppDatabase, $CurrenciesTable, Currency>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CurrenciesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CurrenciesTable,
      Currency,
      $$CurrenciesTableFilterComposer,
      $$CurrenciesTableOrderingComposer,
      $$CurrenciesTableAnnotationComposer,
      $$CurrenciesTableCreateCompanionBuilder,
      $$CurrenciesTableUpdateCompanionBuilder,
      (Currency, BaseReferences<_$AppDatabase, $CurrenciesTable, Currency>),
      Currency,
      PrefetchHooks Function()
    >;
typedef $$AccountsTableCreateCompanionBuilder = AccountsCompanion Function({
  required String id,
  required String name,
  required String type,
  Value<String?> accountRole,
  Value<bool> active,
  Value<bool> includeNetWorth,
  Value<bool> objectHasCurrencySetting,
  Value<String?> currencyId,
  required String currencyCode,
  Value<String> currencyName,
  required String currencySymbol,
  Value<int> currencyDecimalPlaces,
  Value<String?> primaryCurrencyId,
  Value<String?> primaryCurrencyCode,
  Value<String?> primaryCurrencySymbol,
  Value<int?> primaryCurrencyDecimalPlaces,
  Value<int> currentBalanceMinor,
  Value<int?> pcCurrentBalanceMinor,
  Value<int> openingBalanceMinor,
  Value<int> virtualBalanceMinor,
  Value<String?> creditCardType,
  Value<String?> liabilityType,
  Value<String?> liabilityDirection,
  Value<String?> notes,
  Value<String?> lastActivity,
  Value<String?> updatedAt,
  Value<DateTime?> syncedAt,
  Value<int> rowid,
});
typedef $$AccountsTableUpdateCompanionBuilder = AccountsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> type,
  Value<String?> accountRole,
  Value<bool> active,
  Value<bool> includeNetWorth,
  Value<bool> objectHasCurrencySetting,
  Value<String?> currencyId,
  Value<String> currencyCode,
  Value<String> currencyName,
  Value<String> currencySymbol,
  Value<int> currencyDecimalPlaces,
  Value<String?> primaryCurrencyId,
  Value<String?> primaryCurrencyCode,
  Value<String?> primaryCurrencySymbol,
  Value<int?> primaryCurrencyDecimalPlaces,
  Value<int> currentBalanceMinor,
  Value<int?> pcCurrentBalanceMinor,
  Value<int> openingBalanceMinor,
  Value<int> virtualBalanceMinor,
  Value<String?> creditCardType,
  Value<String?> liabilityType,
  Value<String?> liabilityDirection,
  Value<String?> notes,
  Value<String?> lastActivity,
  Value<String?> updatedAt,
  Value<DateTime?> syncedAt,
  Value<int> rowid,
});

final class $$AccountsTableReferences
    extends BaseReferences<_$AppDatabase, $AccountsTable, Account> {
  $$AccountsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AccountMetaTable, List<AccountMetaData>>
  _accountMetaRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.accountMeta,
    aliasName: 'accounts__id__account_meta__account_id',
  );

  $$AccountMetaTableProcessedTableManager get accountMetaRefs {
    final manager = $$AccountMetaTableTableManager(
      $_db,
      $_db.accountMeta,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_accountMetaRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AccountsTableFilterComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountRole => $composableBuilder(
    column: $table.accountRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get includeNetWorth => $composableBuilder(
    column: $table.includeNetWorth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get objectHasCurrencySetting => $composableBuilder(
    column: $table.objectHasCurrencySetting,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyId => $composableBuilder(
    column: $table.currencyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyName => $composableBuilder(
    column: $table.currencyName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currencyDecimalPlaces => $composableBuilder(
    column: $table.currencyDecimalPlaces,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primaryCurrencyId => $composableBuilder(
    column: $table.primaryCurrencyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primaryCurrencyCode => $composableBuilder(
    column: $table.primaryCurrencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primaryCurrencySymbol => $composableBuilder(
    column: $table.primaryCurrencySymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get primaryCurrencyDecimalPlaces => $composableBuilder(
    column: $table.primaryCurrencyDecimalPlaces,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentBalanceMinor => $composableBuilder(
    column: $table.currentBalanceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pcCurrentBalanceMinor => $composableBuilder(
    column: $table.pcCurrentBalanceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get openingBalanceMinor => $composableBuilder(
    column: $table.openingBalanceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get virtualBalanceMinor => $composableBuilder(
    column: $table.virtualBalanceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creditCardType => $composableBuilder(
    column: $table.creditCardType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get liabilityType => $composableBuilder(
    column: $table.liabilityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get liabilityDirection => $composableBuilder(
    column: $table.liabilityDirection,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastActivity => $composableBuilder(
    column: $table.lastActivity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> accountMetaRefs(
    Expression<bool> Function($$AccountMetaTableFilterComposer f) f,
  ) {
    final $$AccountMetaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accountMeta,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountMetaTableFilterComposer(
            $db: $db,
            $table: $db.accountMeta,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountRole => $composableBuilder(
    column: $table.accountRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get includeNetWorth => $composableBuilder(
    column: $table.includeNetWorth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get objectHasCurrencySetting => $composableBuilder(
    column: $table.objectHasCurrencySetting,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyId => $composableBuilder(
    column: $table.currencyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyName => $composableBuilder(
    column: $table.currencyName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currencyDecimalPlaces => $composableBuilder(
    column: $table.currencyDecimalPlaces,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryCurrencyId => $composableBuilder(
    column: $table.primaryCurrencyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryCurrencyCode => $composableBuilder(
    column: $table.primaryCurrencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryCurrencySymbol => $composableBuilder(
    column: $table.primaryCurrencySymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get primaryCurrencyDecimalPlaces => $composableBuilder(
    column: $table.primaryCurrencyDecimalPlaces,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentBalanceMinor => $composableBuilder(
    column: $table.currentBalanceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pcCurrentBalanceMinor => $composableBuilder(
    column: $table.pcCurrentBalanceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get openingBalanceMinor => $composableBuilder(
    column: $table.openingBalanceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get virtualBalanceMinor => $composableBuilder(
    column: $table.virtualBalanceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creditCardType => $composableBuilder(
    column: $table.creditCardType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get liabilityType => $composableBuilder(
    column: $table.liabilityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get liabilityDirection => $composableBuilder(
    column: $table.liabilityDirection,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastActivity => $composableBuilder(
    column: $table.lastActivity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get accountRole => $composableBuilder(
    column: $table.accountRole,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<bool> get includeNetWorth => $composableBuilder(
    column: $table.includeNetWorth,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get objectHasCurrencySetting => $composableBuilder(
    column: $table.objectHasCurrencySetting,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyId => $composableBuilder(
    column: $table.currencyId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyName => $composableBuilder(
    column: $table.currencyName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currencyDecimalPlaces => $composableBuilder(
    column: $table.currencyDecimalPlaces,
    builder: (column) => column,
  );

  GeneratedColumn<String> get primaryCurrencyId => $composableBuilder(
    column: $table.primaryCurrencyId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get primaryCurrencyCode => $composableBuilder(
    column: $table.primaryCurrencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get primaryCurrencySymbol => $composableBuilder(
    column: $table.primaryCurrencySymbol,
    builder: (column) => column,
  );

  GeneratedColumn<int> get primaryCurrencyDecimalPlaces => $composableBuilder(
    column: $table.primaryCurrencyDecimalPlaces,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentBalanceMinor => $composableBuilder(
    column: $table.currentBalanceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pcCurrentBalanceMinor => $composableBuilder(
    column: $table.pcCurrentBalanceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get openingBalanceMinor => $composableBuilder(
    column: $table.openingBalanceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get virtualBalanceMinor => $composableBuilder(
    column: $table.virtualBalanceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get creditCardType => $composableBuilder(
    column: $table.creditCardType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get liabilityType => $composableBuilder(
    column: $table.liabilityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get liabilityDirection => $composableBuilder(
    column: $table.liabilityDirection,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get lastActivity => $composableBuilder(
    column: $table.lastActivity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);

  Expression<T> accountMetaRefs<T extends Object>(
    Expression<T> Function($$AccountMetaTableAnnotationComposer a) f,
  ) {
    final $$AccountMetaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accountMeta,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountMetaTableAnnotationComposer(
            $db: $db,
            $table: $db.accountMeta,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AccountsTable,
          Account,
          $$AccountsTableFilterComposer,
          $$AccountsTableOrderingComposer,
          $$AccountsTableAnnotationComposer,
          $$AccountsTableCreateCompanionBuilder,
          $$AccountsTableUpdateCompanionBuilder,
          (Account, $$AccountsTableReferences),
          Account,
          PrefetchHooks Function({bool accountMetaRefs})
        > {
  $$AccountsTableTableManager(_$AppDatabase db, $AccountsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> accountRole = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<bool> includeNetWorth = const Value.absent(),
                Value<bool> objectHasCurrencySetting = const Value.absent(),
                Value<String?> currencyId = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String> currencyName = const Value.absent(),
                Value<String> currencySymbol = const Value.absent(),
                Value<int> currencyDecimalPlaces = const Value.absent(),
                Value<String?> primaryCurrencyId = const Value.absent(),
                Value<String?> primaryCurrencyCode = const Value.absent(),
                Value<String?> primaryCurrencySymbol = const Value.absent(),
                Value<int?> primaryCurrencyDecimalPlaces = const Value.absent(),
                Value<int> currentBalanceMinor = const Value.absent(),
                Value<int?> pcCurrentBalanceMinor = const Value.absent(),
                Value<int> openingBalanceMinor = const Value.absent(),
                Value<int> virtualBalanceMinor = const Value.absent(),
                Value<String?> creditCardType = const Value.absent(),
                Value<String?> liabilityType = const Value.absent(),
                Value<String?> liabilityDirection = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> lastActivity = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AccountsCompanion(
                id: id,
                name: name,
                type: type,
                accountRole: accountRole,
                active: active,
                includeNetWorth: includeNetWorth,
                objectHasCurrencySetting: objectHasCurrencySetting,
                currencyId: currencyId,
                currencyCode: currencyCode,
                currencyName: currencyName,
                currencySymbol: currencySymbol,
                currencyDecimalPlaces: currencyDecimalPlaces,
                primaryCurrencyId: primaryCurrencyId,
                primaryCurrencyCode: primaryCurrencyCode,
                primaryCurrencySymbol: primaryCurrencySymbol,
                primaryCurrencyDecimalPlaces: primaryCurrencyDecimalPlaces,
                currentBalanceMinor: currentBalanceMinor,
                pcCurrentBalanceMinor: pcCurrentBalanceMinor,
                openingBalanceMinor: openingBalanceMinor,
                virtualBalanceMinor: virtualBalanceMinor,
                creditCardType: creditCardType,
                liabilityType: liabilityType,
                liabilityDirection: liabilityDirection,
                notes: notes,
                lastActivity: lastActivity,
                updatedAt: updatedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String type,
                Value<String?> accountRole = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<bool> includeNetWorth = const Value.absent(),
                Value<bool> objectHasCurrencySetting = const Value.absent(),
                Value<String?> currencyId = const Value.absent(),
                required String currencyCode,
                Value<String> currencyName = const Value.absent(),
                required String currencySymbol,
                Value<int> currencyDecimalPlaces = const Value.absent(),
                Value<String?> primaryCurrencyId = const Value.absent(),
                Value<String?> primaryCurrencyCode = const Value.absent(),
                Value<String?> primaryCurrencySymbol = const Value.absent(),
                Value<int?> primaryCurrencyDecimalPlaces = const Value.absent(),
                Value<int> currentBalanceMinor = const Value.absent(),
                Value<int?> pcCurrentBalanceMinor = const Value.absent(),
                Value<int> openingBalanceMinor = const Value.absent(),
                Value<int> virtualBalanceMinor = const Value.absent(),
                Value<String?> creditCardType = const Value.absent(),
                Value<String?> liabilityType = const Value.absent(),
                Value<String?> liabilityDirection = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> lastActivity = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AccountsCompanion.insert(
                id: id,
                name: name,
                type: type,
                accountRole: accountRole,
                active: active,
                includeNetWorth: includeNetWorth,
                objectHasCurrencySetting: objectHasCurrencySetting,
                currencyId: currencyId,
                currencyCode: currencyCode,
                currencyName: currencyName,
                currencySymbol: currencySymbol,
                currencyDecimalPlaces: currencyDecimalPlaces,
                primaryCurrencyId: primaryCurrencyId,
                primaryCurrencyCode: primaryCurrencyCode,
                primaryCurrencySymbol: primaryCurrencySymbol,
                primaryCurrencyDecimalPlaces: primaryCurrencyDecimalPlaces,
                currentBalanceMinor: currentBalanceMinor,
                pcCurrentBalanceMinor: pcCurrentBalanceMinor,
                openingBalanceMinor: openingBalanceMinor,
                virtualBalanceMinor: virtualBalanceMinor,
                creditCardType: creditCardType,
                liabilityType: liabilityType,
                liabilityDirection: liabilityDirection,
                notes: notes,
                lastActivity: lastActivity,
                updatedAt: updatedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AccountsTable, Account>(table),
                  $$AccountsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({accountMetaRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (accountMetaRefs) db.accountMeta],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (accountMetaRefs)
                    await $_getPrefetchedDataByColumns<
                      Account,
                      $AccountsTable,
                      AccountMetaData,
                      $AccountMetaTable
                    >(
                      currentTable: table,
                      referencedTable: $$AccountsTableReferences
                          ._accountMetaRefsTable(db),
                      managerFromTypedResult: (p0) => $$AccountsTableReferences(
                        db,
                        table,
                        p0,
                      ).accountMetaRefs,
                      currentColumn: 'id',
                      referencedColumn: 'account_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$AccountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AccountsTable,
      Account,
      $$AccountsTableFilterComposer,
      $$AccountsTableOrderingComposer,
      $$AccountsTableAnnotationComposer,
      $$AccountsTableCreateCompanionBuilder,
      $$AccountsTableUpdateCompanionBuilder,
      (Account, $$AccountsTableReferences),
      Account,
      PrefetchHooks Function({bool accountMetaRefs})
    >;
typedef $$AccountMetaTableCreateCompanionBuilder =
    AccountMetaCompanion Function({
      required String accountId,
      Value<String> localRole,
      Value<int> reserveMinor,
      Value<int> displayOrder,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$AccountMetaTableUpdateCompanionBuilder =
    AccountMetaCompanion Function({
      Value<String> accountId,
      Value<String> localRole,
      Value<int> reserveMinor,
      Value<int> displayOrder,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$AccountMetaTableReferences
    extends BaseReferences<_$AppDatabase, $AccountMetaTable, AccountMetaData> {
  $$AccountMetaTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AccountsTable _accountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias('account_meta__account_id__accounts__id');

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<String>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AccountMetaTableFilterComposer
    extends Composer<_$AppDatabase, $AccountMetaTable> {
  $$AccountMetaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get localRole => $composableBuilder(
    column: $table.localRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reserveMinor => $composableBuilder(
    column: $table.reserveMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountMetaTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountMetaTable> {
  $$AccountMetaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get localRole => $composableBuilder(
    column: $table.localRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reserveMinor => $composableBuilder(
    column: $table.reserveMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountMetaTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountMetaTable> {
  $$AccountMetaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get localRole =>
      $composableBuilder(column: $table.localRole, builder: (column) => column);

  GeneratedColumn<int> get reserveMinor => $composableBuilder(
    column: $table.reserveMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountMetaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AccountMetaTable,
          AccountMetaData,
          $$AccountMetaTableFilterComposer,
          $$AccountMetaTableOrderingComposer,
          $$AccountMetaTableAnnotationComposer,
          $$AccountMetaTableCreateCompanionBuilder,
          $$AccountMetaTableUpdateCompanionBuilder,
          (AccountMetaData, $$AccountMetaTableReferences),
          AccountMetaData,
          PrefetchHooks Function({bool accountId})
        > {
  $$AccountMetaTableTableManager(_$AppDatabase db, $AccountMetaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountMetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountMetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountMetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> accountId = const Value.absent(),
                Value<String> localRole = const Value.absent(),
                Value<int> reserveMinor = const Value.absent(),
                Value<int> displayOrder = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AccountMetaCompanion(
                accountId: accountId,
                localRole: localRole,
                reserveMinor: reserveMinor,
                displayOrder: displayOrder,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String accountId,
                Value<String> localRole = const Value.absent(),
                Value<int> reserveMinor = const Value.absent(),
                Value<int> displayOrder = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AccountMetaCompanion.insert(
                accountId: accountId,
                localRole: localRole,
                reserveMinor: reserveMinor,
                displayOrder: displayOrder,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AccountMetaTable, AccountMetaData>(table),
                  $$AccountMetaTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({accountId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (accountId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.accountId,
                        referencedTable: $$AccountMetaTableReferences
                            ._accountIdTable(db),
                        referencedColumn: $$AccountMetaTableReferences
                            ._accountIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AccountMetaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AccountMetaTable,
      AccountMetaData,
      $$AccountMetaTableFilterComposer,
      $$AccountMetaTableOrderingComposer,
      $$AccountMetaTableAnnotationComposer,
      $$AccountMetaTableCreateCompanionBuilder,
      $$AccountMetaTableUpdateCompanionBuilder,
      (AccountMetaData, $$AccountMetaTableReferences),
      AccountMetaData,
      PrefetchHooks Function({bool accountId})
    >;
typedef $$CategoriesTableCreateCompanionBuilder = CategoriesCompanion Function({
  required String id,
  required String name,
  Value<String?> color,
  Value<String?> notes,
  Value<bool> objectHasCurrencySetting,
  Value<String?> primaryCurrencyCode,
  Value<String?> primaryCurrencySymbol,
  Value<int?> primaryCurrencyDecimalPlaces,
  Value<String?> updatedAt,
  Value<DateTime?> syncedAt,
  Value<int> rowid,
});
typedef $$CategoriesTableUpdateCompanionBuilder = CategoriesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String?> color,
  Value<String?> notes,
  Value<bool> objectHasCurrencySetting,
  Value<String?> primaryCurrencyCode,
  Value<String?> primaryCurrencySymbol,
  Value<int?> primaryCurrencyDecimalPlaces,
  Value<String?> updatedAt,
  Value<DateTime?> syncedAt,
  Value<int> rowid,
});

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get objectHasCurrencySetting => $composableBuilder(
    column: $table.objectHasCurrencySetting,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primaryCurrencyCode => $composableBuilder(
    column: $table.primaryCurrencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primaryCurrencySymbol => $composableBuilder(
    column: $table.primaryCurrencySymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get primaryCurrencyDecimalPlaces => $composableBuilder(
    column: $table.primaryCurrencyDecimalPlaces,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get objectHasCurrencySetting => $composableBuilder(
    column: $table.objectHasCurrencySetting,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryCurrencyCode => $composableBuilder(
    column: $table.primaryCurrencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryCurrencySymbol => $composableBuilder(
    column: $table.primaryCurrencySymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get primaryCurrencyDecimalPlaces => $composableBuilder(
    column: $table.primaryCurrencyDecimalPlaces,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get objectHasCurrencySetting => $composableBuilder(
    column: $table.objectHasCurrencySetting,
    builder: (column) => column,
  );

  GeneratedColumn<String> get primaryCurrencyCode => $composableBuilder(
    column: $table.primaryCurrencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get primaryCurrencySymbol => $composableBuilder(
    column: $table.primaryCurrencySymbol,
    builder: (column) => column,
  );

  GeneratedColumn<int> get primaryCurrencyDecimalPlaces => $composableBuilder(
    column: $table.primaryCurrencyDecimalPlaces,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);
}

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTable,
          Category,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (Category, BaseReferences<_$AppDatabase, $CategoriesTable, Category>),
          Category,
          PrefetchHooks Function()
        > {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> objectHasCurrencySetting = const Value.absent(),
                Value<String?> primaryCurrencyCode = const Value.absent(),
                Value<String?> primaryCurrencySymbol = const Value.absent(),
                Value<int?> primaryCurrencyDecimalPlaces = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion(
                id: id,
                name: name,
                color: color,
                notes: notes,
                objectHasCurrencySetting: objectHasCurrencySetting,
                primaryCurrencyCode: primaryCurrencyCode,
                primaryCurrencySymbol: primaryCurrencySymbol,
                primaryCurrencyDecimalPlaces: primaryCurrencyDecimalPlaces,
                updatedAt: updatedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> color = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> objectHasCurrencySetting = const Value.absent(),
                Value<String?> primaryCurrencyCode = const Value.absent(),
                Value<String?> primaryCurrencySymbol = const Value.absent(),
                Value<int?> primaryCurrencyDecimalPlaces = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion.insert(
                id: id,
                name: name,
                color: color,
                notes: notes,
                objectHasCurrencySetting: objectHasCurrencySetting,
                primaryCurrencyCode: primaryCurrencyCode,
                primaryCurrencySymbol: primaryCurrencySymbol,
                primaryCurrencyDecimalPlaces: primaryCurrencyDecimalPlaces,
                updatedAt: updatedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CategoriesTable, Category>(table),
                  BaseReferences<_$AppDatabase, $CategoriesTable, Category>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTable,
      Category,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (Category, BaseReferences<_$AppDatabase, $CategoriesTable, Category>),
      Category,
      PrefetchHooks Function()
    >;
typedef $$BudgetsTableCreateCompanionBuilder = BudgetsCompanion Function({
  required String id,
  required String name,
  Value<bool> active,
  Value<int> order,
  Value<String?> notes,
  Value<String?> autoBudgetType,
  Value<String?> autoBudgetPeriod,
  Value<String?> updatedAt,
  Value<DateTime?> syncedAt,
  Value<int> rowid,
});
typedef $$BudgetsTableUpdateCompanionBuilder = BudgetsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<bool> active,
  Value<int> order,
  Value<String?> notes,
  Value<String?> autoBudgetType,
  Value<String?> autoBudgetPeriod,
  Value<String?> updatedAt,
  Value<DateTime?> syncedAt,
  Value<int> rowid,
});

class $$BudgetsTableFilterComposer
    extends Composer<_$AppDatabase, $BudgetsTable> {
  $$BudgetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get autoBudgetType => $composableBuilder(
    column: $table.autoBudgetType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get autoBudgetPeriod => $composableBuilder(
    column: $table.autoBudgetPeriod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BudgetsTableOrderingComposer
    extends Composer<_$AppDatabase, $BudgetsTable> {
  $$BudgetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get autoBudgetType => $composableBuilder(
    column: $table.autoBudgetType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get autoBudgetPeriod => $composableBuilder(
    column: $table.autoBudgetPeriod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BudgetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BudgetsTable> {
  $$BudgetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<int> get order =>
      $composableBuilder(column: $table.order, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get autoBudgetType => $composableBuilder(
    column: $table.autoBudgetType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get autoBudgetPeriod => $composableBuilder(
    column: $table.autoBudgetPeriod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);
}

class $$BudgetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BudgetsTable,
          Budget,
          $$BudgetsTableFilterComposer,
          $$BudgetsTableOrderingComposer,
          $$BudgetsTableAnnotationComposer,
          $$BudgetsTableCreateCompanionBuilder,
          $$BudgetsTableUpdateCompanionBuilder,
          (Budget, BaseReferences<_$AppDatabase, $BudgetsTable, Budget>),
          Budget,
          PrefetchHooks Function()
        > {
  $$BudgetsTableTableManager(_$AppDatabase db, $BudgetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BudgetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BudgetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BudgetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> order = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> autoBudgetType = const Value.absent(),
                Value<String?> autoBudgetPeriod = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BudgetsCompanion(
                id: id,
                name: name,
                active: active,
                order: order,
                notes: notes,
                autoBudgetType: autoBudgetType,
                autoBudgetPeriod: autoBudgetPeriod,
                updatedAt: updatedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<bool> active = const Value.absent(),
                Value<int> order = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> autoBudgetType = const Value.absent(),
                Value<String?> autoBudgetPeriod = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BudgetsCompanion.insert(
                id: id,
                name: name,
                active: active,
                order: order,
                notes: notes,
                autoBudgetType: autoBudgetType,
                autoBudgetPeriod: autoBudgetPeriod,
                updatedAt: updatedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BudgetsTable, Budget>(table),
                  BaseReferences<_$AppDatabase, $BudgetsTable, Budget>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BudgetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BudgetsTable,
      Budget,
      $$BudgetsTableFilterComposer,
      $$BudgetsTableOrderingComposer,
      $$BudgetsTableAnnotationComposer,
      $$BudgetsTableCreateCompanionBuilder,
      $$BudgetsTableUpdateCompanionBuilder,
      (Budget, BaseReferences<_$AppDatabase, $BudgetsTable, Budget>),
      Budget,
      PrefetchHooks Function()
    >;
typedef $$BudgetLimitsTableCreateCompanionBuilder =
    BudgetLimitsCompanion Function({
      required String id,
      required String budgetId,
      required DateTime start,
      required DateTime end,
      required String currencyCode,
      required String currencySymbol,
      Value<int> currencyDecimalPlaces,
      required int amountMinor,
      Value<int?> pcAmountMinor,
      Value<String?> primaryCurrencyCode,
      Value<String?> primaryCurrencySymbol,
      Value<int?> primaryCurrencyDecimalPlaces,
      Value<String?> period,
      Value<String?> updatedAt,
      Value<DateTime?> syncedAt,
      Value<int> rowid,
    });
typedef $$BudgetLimitsTableUpdateCompanionBuilder =
    BudgetLimitsCompanion Function({
      Value<String> id,
      Value<String> budgetId,
      Value<DateTime> start,
      Value<DateTime> end,
      Value<String> currencyCode,
      Value<String> currencySymbol,
      Value<int> currencyDecimalPlaces,
      Value<int> amountMinor,
      Value<int?> pcAmountMinor,
      Value<String?> primaryCurrencyCode,
      Value<String?> primaryCurrencySymbol,
      Value<int?> primaryCurrencyDecimalPlaces,
      Value<String?> period,
      Value<String?> updatedAt,
      Value<DateTime?> syncedAt,
      Value<int> rowid,
    });

class $$BudgetLimitsTableFilterComposer
    extends Composer<_$AppDatabase, $BudgetLimitsTable> {
  $$BudgetLimitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get budgetId => $composableBuilder(
    column: $table.budgetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get end => $composableBuilder(
    column: $table.end,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currencyDecimalPlaces => $composableBuilder(
    column: $table.currencyDecimalPlaces,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pcAmountMinor => $composableBuilder(
    column: $table.pcAmountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primaryCurrencyCode => $composableBuilder(
    column: $table.primaryCurrencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primaryCurrencySymbol => $composableBuilder(
    column: $table.primaryCurrencySymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get primaryCurrencyDecimalPlaces => $composableBuilder(
    column: $table.primaryCurrencyDecimalPlaces,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get period => $composableBuilder(
    column: $table.period,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BudgetLimitsTableOrderingComposer
    extends Composer<_$AppDatabase, $BudgetLimitsTable> {
  $$BudgetLimitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get budgetId => $composableBuilder(
    column: $table.budgetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get end => $composableBuilder(
    column: $table.end,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currencyDecimalPlaces => $composableBuilder(
    column: $table.currencyDecimalPlaces,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pcAmountMinor => $composableBuilder(
    column: $table.pcAmountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryCurrencyCode => $composableBuilder(
    column: $table.primaryCurrencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryCurrencySymbol => $composableBuilder(
    column: $table.primaryCurrencySymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get primaryCurrencyDecimalPlaces => $composableBuilder(
    column: $table.primaryCurrencyDecimalPlaces,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get period => $composableBuilder(
    column: $table.period,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BudgetLimitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BudgetLimitsTable> {
  $$BudgetLimitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get budgetId =>
      $composableBuilder(column: $table.budgetId, builder: (column) => column);

  GeneratedColumn<DateTime> get start =>
      $composableBuilder(column: $table.start, builder: (column) => column);

  GeneratedColumn<DateTime> get end =>
      $composableBuilder(column: $table.end, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currencyDecimalPlaces => $composableBuilder(
    column: $table.currencyDecimalPlaces,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pcAmountMinor => $composableBuilder(
    column: $table.pcAmountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get primaryCurrencyCode => $composableBuilder(
    column: $table.primaryCurrencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get primaryCurrencySymbol => $composableBuilder(
    column: $table.primaryCurrencySymbol,
    builder: (column) => column,
  );

  GeneratedColumn<int> get primaryCurrencyDecimalPlaces => $composableBuilder(
    column: $table.primaryCurrencyDecimalPlaces,
    builder: (column) => column,
  );

  GeneratedColumn<String> get period =>
      $composableBuilder(column: $table.period, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);
}

class $$BudgetLimitsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BudgetLimitsTable,
          BudgetLimit,
          $$BudgetLimitsTableFilterComposer,
          $$BudgetLimitsTableOrderingComposer,
          $$BudgetLimitsTableAnnotationComposer,
          $$BudgetLimitsTableCreateCompanionBuilder,
          $$BudgetLimitsTableUpdateCompanionBuilder,
          (
            BudgetLimit,
            BaseReferences<_$AppDatabase, $BudgetLimitsTable, BudgetLimit>,
          ),
          BudgetLimit,
          PrefetchHooks Function()
        > {
  $$BudgetLimitsTableTableManager(_$AppDatabase db, $BudgetLimitsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BudgetLimitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BudgetLimitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BudgetLimitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> budgetId = const Value.absent(),
                Value<DateTime> start = const Value.absent(),
                Value<DateTime> end = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String> currencySymbol = const Value.absent(),
                Value<int> currencyDecimalPlaces = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<int?> pcAmountMinor = const Value.absent(),
                Value<String?> primaryCurrencyCode = const Value.absent(),
                Value<String?> primaryCurrencySymbol = const Value.absent(),
                Value<int?> primaryCurrencyDecimalPlaces = const Value.absent(),
                Value<String?> period = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BudgetLimitsCompanion(
                id: id,
                budgetId: budgetId,
                start: start,
                end: end,
                currencyCode: currencyCode,
                currencySymbol: currencySymbol,
                currencyDecimalPlaces: currencyDecimalPlaces,
                amountMinor: amountMinor,
                pcAmountMinor: pcAmountMinor,
                primaryCurrencyCode: primaryCurrencyCode,
                primaryCurrencySymbol: primaryCurrencySymbol,
                primaryCurrencyDecimalPlaces: primaryCurrencyDecimalPlaces,
                period: period,
                updatedAt: updatedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String budgetId,
                required DateTime start,
                required DateTime end,
                required String currencyCode,
                required String currencySymbol,
                Value<int> currencyDecimalPlaces = const Value.absent(),
                required int amountMinor,
                Value<int?> pcAmountMinor = const Value.absent(),
                Value<String?> primaryCurrencyCode = const Value.absent(),
                Value<String?> primaryCurrencySymbol = const Value.absent(),
                Value<int?> primaryCurrencyDecimalPlaces = const Value.absent(),
                Value<String?> period = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BudgetLimitsCompanion.insert(
                id: id,
                budgetId: budgetId,
                start: start,
                end: end,
                currencyCode: currencyCode,
                currencySymbol: currencySymbol,
                currencyDecimalPlaces: currencyDecimalPlaces,
                amountMinor: amountMinor,
                pcAmountMinor: pcAmountMinor,
                primaryCurrencyCode: primaryCurrencyCode,
                primaryCurrencySymbol: primaryCurrencySymbol,
                primaryCurrencyDecimalPlaces: primaryCurrencyDecimalPlaces,
                period: period,
                updatedAt: updatedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BudgetLimitsTable, BudgetLimit>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $BudgetLimitsTable,
                    BudgetLimit
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BudgetLimitsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BudgetLimitsTable,
      BudgetLimit,
      $$BudgetLimitsTableFilterComposer,
      $$BudgetLimitsTableOrderingComposer,
      $$BudgetLimitsTableAnnotationComposer,
      $$BudgetLimitsTableCreateCompanionBuilder,
      $$BudgetLimitsTableUpdateCompanionBuilder,
      (
        BudgetLimit,
        BaseReferences<_$AppDatabase, $BudgetLimitsTable, BudgetLimit>,
      ),
      BudgetLimit,
      PrefetchHooks Function()
    >;
typedef $$BillsTableCreateCompanionBuilder = BillsCompanion Function({
  required String id,
  required String name,
  Value<bool> active,
  required String currencyCode,
  required String currencySymbol,
  Value<int> currencyDecimalPlaces,
  Value<int> amountMinMinor,
  Value<int> amountMaxMinor,
  Value<int> amountAvgMinor,
  Value<String> repeatFreq,
  Value<DateTime?> nextExpectedMatch,
  Value<String?> paidDatesJson,
  Value<String?> payDatesJson,
  Value<int> order,
  Value<String?> notes,
  Value<String?> updatedAt,
  Value<DateTime?> syncedAt,
  Value<int> rowid,
});
typedef $$BillsTableUpdateCompanionBuilder = BillsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<bool> active,
  Value<String> currencyCode,
  Value<String> currencySymbol,
  Value<int> currencyDecimalPlaces,
  Value<int> amountMinMinor,
  Value<int> amountMaxMinor,
  Value<int> amountAvgMinor,
  Value<String> repeatFreq,
  Value<DateTime?> nextExpectedMatch,
  Value<String?> paidDatesJson,
  Value<String?> payDatesJson,
  Value<int> order,
  Value<String?> notes,
  Value<String?> updatedAt,
  Value<DateTime?> syncedAt,
  Value<int> rowid,
});

class $$BillsTableFilterComposer extends Composer<_$AppDatabase, $BillsTable> {
  $$BillsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currencyDecimalPlaces => $composableBuilder(
    column: $table.currencyDecimalPlaces,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinMinor => $composableBuilder(
    column: $table.amountMinMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMaxMinor => $composableBuilder(
    column: $table.amountMaxMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountAvgMinor => $composableBuilder(
    column: $table.amountAvgMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get repeatFreq => $composableBuilder(
    column: $table.repeatFreq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextExpectedMatch => $composableBuilder(
    column: $table.nextExpectedMatch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paidDatesJson => $composableBuilder(
    column: $table.paidDatesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payDatesJson => $composableBuilder(
    column: $table.payDatesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BillsTableOrderingComposer
    extends Composer<_$AppDatabase, $BillsTable> {
  $$BillsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currencyDecimalPlaces => $composableBuilder(
    column: $table.currencyDecimalPlaces,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinMinor => $composableBuilder(
    column: $table.amountMinMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMaxMinor => $composableBuilder(
    column: $table.amountMaxMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountAvgMinor => $composableBuilder(
    column: $table.amountAvgMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get repeatFreq => $composableBuilder(
    column: $table.repeatFreq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextExpectedMatch => $composableBuilder(
    column: $table.nextExpectedMatch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paidDatesJson => $composableBuilder(
    column: $table.paidDatesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payDatesJson => $composableBuilder(
    column: $table.payDatesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BillsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BillsTable> {
  $$BillsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currencyDecimalPlaces => $composableBuilder(
    column: $table.currencyDecimalPlaces,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountMinMinor => $composableBuilder(
    column: $table.amountMinMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountMaxMinor => $composableBuilder(
    column: $table.amountMaxMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountAvgMinor => $composableBuilder(
    column: $table.amountAvgMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get repeatFreq => $composableBuilder(
    column: $table.repeatFreq,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextExpectedMatch => $composableBuilder(
    column: $table.nextExpectedMatch,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paidDatesJson => $composableBuilder(
    column: $table.paidDatesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payDatesJson => $composableBuilder(
    column: $table.payDatesJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get order =>
      $composableBuilder(column: $table.order, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);
}

class $$BillsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BillsTable,
          Bill,
          $$BillsTableFilterComposer,
          $$BillsTableOrderingComposer,
          $$BillsTableAnnotationComposer,
          $$BillsTableCreateCompanionBuilder,
          $$BillsTableUpdateCompanionBuilder,
          (Bill, BaseReferences<_$AppDatabase, $BillsTable, Bill>),
          Bill,
          PrefetchHooks Function()
        > {
  $$BillsTableTableManager(_$AppDatabase db, $BillsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BillsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BillsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BillsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String> currencySymbol = const Value.absent(),
                Value<int> currencyDecimalPlaces = const Value.absent(),
                Value<int> amountMinMinor = const Value.absent(),
                Value<int> amountMaxMinor = const Value.absent(),
                Value<int> amountAvgMinor = const Value.absent(),
                Value<String> repeatFreq = const Value.absent(),
                Value<DateTime?> nextExpectedMatch = const Value.absent(),
                Value<String?> paidDatesJson = const Value.absent(),
                Value<String?> payDatesJson = const Value.absent(),
                Value<int> order = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BillsCompanion(
                id: id,
                name: name,
                active: active,
                currencyCode: currencyCode,
                currencySymbol: currencySymbol,
                currencyDecimalPlaces: currencyDecimalPlaces,
                amountMinMinor: amountMinMinor,
                amountMaxMinor: amountMaxMinor,
                amountAvgMinor: amountAvgMinor,
                repeatFreq: repeatFreq,
                nextExpectedMatch: nextExpectedMatch,
                paidDatesJson: paidDatesJson,
                payDatesJson: payDatesJson,
                order: order,
                notes: notes,
                updatedAt: updatedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<bool> active = const Value.absent(),
                required String currencyCode,
                required String currencySymbol,
                Value<int> currencyDecimalPlaces = const Value.absent(),
                Value<int> amountMinMinor = const Value.absent(),
                Value<int> amountMaxMinor = const Value.absent(),
                Value<int> amountAvgMinor = const Value.absent(),
                Value<String> repeatFreq = const Value.absent(),
                Value<DateTime?> nextExpectedMatch = const Value.absent(),
                Value<String?> paidDatesJson = const Value.absent(),
                Value<String?> payDatesJson = const Value.absent(),
                Value<int> order = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BillsCompanion.insert(
                id: id,
                name: name,
                active: active,
                currencyCode: currencyCode,
                currencySymbol: currencySymbol,
                currencyDecimalPlaces: currencyDecimalPlaces,
                amountMinMinor: amountMinMinor,
                amountMaxMinor: amountMaxMinor,
                amountAvgMinor: amountAvgMinor,
                repeatFreq: repeatFreq,
                nextExpectedMatch: nextExpectedMatch,
                paidDatesJson: paidDatesJson,
                payDatesJson: payDatesJson,
                order: order,
                notes: notes,
                updatedAt: updatedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BillsTable, Bill>(table),
                  BaseReferences<_$AppDatabase, $BillsTable, Bill>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BillsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BillsTable,
      Bill,
      $$BillsTableFilterComposer,
      $$BillsTableOrderingComposer,
      $$BillsTableAnnotationComposer,
      $$BillsTableCreateCompanionBuilder,
      $$BillsTableUpdateCompanionBuilder,
      (Bill, BaseReferences<_$AppDatabase, $BillsTable, Bill>),
      Bill,
      PrefetchHooks Function()
    >;
typedef $$PiggyBanksTableCreateCompanionBuilder = PiggyBanksCompanion Function({
  required String id,
  required String name,
  Value<String?> accountId,
  Value<String?> accountName,
  required String currencyCode,
  required String currencySymbol,
  Value<int> currencyDecimalPlaces,
  Value<int> targetAmountMinor,
  Value<int> currentAmountMinor,
  Value<int> leftToSaveMinor,
  Value<int?> percentage,
  Value<bool> active,
  Value<int> order,
  Value<String?> notes,
  Value<String?> updatedAt,
  Value<DateTime?> syncedAt,
  Value<int> rowid,
});
typedef $$PiggyBanksTableUpdateCompanionBuilder = PiggyBanksCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String?> accountId,
  Value<String?> accountName,
  Value<String> currencyCode,
  Value<String> currencySymbol,
  Value<int> currencyDecimalPlaces,
  Value<int> targetAmountMinor,
  Value<int> currentAmountMinor,
  Value<int> leftToSaveMinor,
  Value<int?> percentage,
  Value<bool> active,
  Value<int> order,
  Value<String?> notes,
  Value<String?> updatedAt,
  Value<DateTime?> syncedAt,
  Value<int> rowid,
});

class $$PiggyBanksTableFilterComposer
    extends Composer<_$AppDatabase, $PiggyBanksTable> {
  $$PiggyBanksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountName => $composableBuilder(
    column: $table.accountName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currencyDecimalPlaces => $composableBuilder(
    column: $table.currencyDecimalPlaces,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetAmountMinor => $composableBuilder(
    column: $table.targetAmountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentAmountMinor => $composableBuilder(
    column: $table.currentAmountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get leftToSaveMinor => $composableBuilder(
    column: $table.leftToSaveMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get percentage => $composableBuilder(
    column: $table.percentage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PiggyBanksTableOrderingComposer
    extends Composer<_$AppDatabase, $PiggyBanksTable> {
  $$PiggyBanksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountName => $composableBuilder(
    column: $table.accountName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currencyDecimalPlaces => $composableBuilder(
    column: $table.currencyDecimalPlaces,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetAmountMinor => $composableBuilder(
    column: $table.targetAmountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentAmountMinor => $composableBuilder(
    column: $table.currentAmountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get leftToSaveMinor => $composableBuilder(
    column: $table.leftToSaveMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get percentage => $composableBuilder(
    column: $table.percentage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PiggyBanksTableAnnotationComposer
    extends Composer<_$AppDatabase, $PiggyBanksTable> {
  $$PiggyBanksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<String> get accountName => $composableBuilder(
    column: $table.accountName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currencyDecimalPlaces => $composableBuilder(
    column: $table.currencyDecimalPlaces,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetAmountMinor => $composableBuilder(
    column: $table.targetAmountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentAmountMinor => $composableBuilder(
    column: $table.currentAmountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get leftToSaveMinor => $composableBuilder(
    column: $table.leftToSaveMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get percentage => $composableBuilder(
    column: $table.percentage,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<int> get order =>
      $composableBuilder(column: $table.order, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);
}

class $$PiggyBanksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PiggyBanksTable,
          PiggyBank,
          $$PiggyBanksTableFilterComposer,
          $$PiggyBanksTableOrderingComposer,
          $$PiggyBanksTableAnnotationComposer,
          $$PiggyBanksTableCreateCompanionBuilder,
          $$PiggyBanksTableUpdateCompanionBuilder,
          (
            PiggyBank,
            BaseReferences<_$AppDatabase, $PiggyBanksTable, PiggyBank>,
          ),
          PiggyBank,
          PrefetchHooks Function()
        > {
  $$PiggyBanksTableTableManager(_$AppDatabase db, $PiggyBanksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PiggyBanksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PiggyBanksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PiggyBanksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> accountId = const Value.absent(),
                Value<String?> accountName = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String> currencySymbol = const Value.absent(),
                Value<int> currencyDecimalPlaces = const Value.absent(),
                Value<int> targetAmountMinor = const Value.absent(),
                Value<int> currentAmountMinor = const Value.absent(),
                Value<int> leftToSaveMinor = const Value.absent(),
                Value<int?> percentage = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> order = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PiggyBanksCompanion(
                id: id,
                name: name,
                accountId: accountId,
                accountName: accountName,
                currencyCode: currencyCode,
                currencySymbol: currencySymbol,
                currencyDecimalPlaces: currencyDecimalPlaces,
                targetAmountMinor: targetAmountMinor,
                currentAmountMinor: currentAmountMinor,
                leftToSaveMinor: leftToSaveMinor,
                percentage: percentage,
                active: active,
                order: order,
                notes: notes,
                updatedAt: updatedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> accountId = const Value.absent(),
                Value<String?> accountName = const Value.absent(),
                required String currencyCode,
                required String currencySymbol,
                Value<int> currencyDecimalPlaces = const Value.absent(),
                Value<int> targetAmountMinor = const Value.absent(),
                Value<int> currentAmountMinor = const Value.absent(),
                Value<int> leftToSaveMinor = const Value.absent(),
                Value<int?> percentage = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> order = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PiggyBanksCompanion.insert(
                id: id,
                name: name,
                accountId: accountId,
                accountName: accountName,
                currencyCode: currencyCode,
                currencySymbol: currencySymbol,
                currencyDecimalPlaces: currencyDecimalPlaces,
                targetAmountMinor: targetAmountMinor,
                currentAmountMinor: currentAmountMinor,
                leftToSaveMinor: leftToSaveMinor,
                percentage: percentage,
                active: active,
                order: order,
                notes: notes,
                updatedAt: updatedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PiggyBanksTable, PiggyBank>(table),
                  BaseReferences<_$AppDatabase, $PiggyBanksTable, PiggyBank>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PiggyBanksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PiggyBanksTable,
      PiggyBank,
      $$PiggyBanksTableFilterComposer,
      $$PiggyBanksTableOrderingComposer,
      $$PiggyBanksTableAnnotationComposer,
      $$PiggyBanksTableCreateCompanionBuilder,
      $$PiggyBanksTableUpdateCompanionBuilder,
      (PiggyBank, BaseReferences<_$AppDatabase, $PiggyBanksTable, PiggyBank>),
      PiggyBank,
      PrefetchHooks Function()
    >;
typedef $$TagsTableCreateCompanionBuilder = TagsCompanion Function({
  required String id,
  required String tag,
  Value<String?> description,
  Value<String?> date,
  Value<String?> updatedAt,
  Value<DateTime?> syncedAt,
  Value<int> rowid,
});
typedef $$TagsTableUpdateCompanionBuilder = TagsCompanion Function({
  Value<String> id,
  Value<String> tag,
  Value<String?> description,
  Value<String?> date,
  Value<String?> updatedAt,
  Value<DateTime?> syncedAt,
  Value<int> rowid,
});

class $$TagsTableFilterComposer extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TagsTableOrderingComposer extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tag =>
      $composableBuilder(column: $table.tag, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);
}

class $$TagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TagsTable,
          Tag,
          $$TagsTableFilterComposer,
          $$TagsTableOrderingComposer,
          $$TagsTableAnnotationComposer,
          $$TagsTableCreateCompanionBuilder,
          $$TagsTableUpdateCompanionBuilder,
          (Tag, BaseReferences<_$AppDatabase, $TagsTable, Tag>),
          Tag,
          PrefetchHooks Function()
        > {
  $$TagsTableTableManager(_$AppDatabase db, $TagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tag = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> date = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TagsCompanion(
                id: id,
                tag: tag,
                description: description,
                date: date,
                updatedAt: updatedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tag,
                Value<String?> description = const Value.absent(),
                Value<String?> date = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TagsCompanion.insert(
                id: id,
                tag: tag,
                description: description,
                date: date,
                updatedAt: updatedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TagsTable, Tag>(table),
                  BaseReferences<_$AppDatabase, $TagsTable, Tag>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TagsTable,
      Tag,
      $$TagsTableFilterComposer,
      $$TagsTableOrderingComposer,
      $$TagsTableAnnotationComposer,
      $$TagsTableCreateCompanionBuilder,
      $$TagsTableUpdateCompanionBuilder,
      (Tag, BaseReferences<_$AppDatabase, $TagsTable, Tag>),
      Tag,
      PrefetchHooks Function()
    >;
typedef $$JournalLinksTableCreateCompanionBuilder =
    JournalLinksCompanion Function({
      required String id,
      Value<String?> linkTypeId,
      required String linkTypeName,
      Value<String?> inwardLabel,
      Value<String?> outwardLabel,
      required String inwardId,
      required String outwardId,
      Value<String?> notes,
      Value<String?> updatedAt,
      Value<DateTime?> syncedAt,
      Value<int> rowid,
    });
typedef $$JournalLinksTableUpdateCompanionBuilder =
    JournalLinksCompanion Function({
      Value<String> id,
      Value<String?> linkTypeId,
      Value<String> linkTypeName,
      Value<String?> inwardLabel,
      Value<String?> outwardLabel,
      Value<String> inwardId,
      Value<String> outwardId,
      Value<String?> notes,
      Value<String?> updatedAt,
      Value<DateTime?> syncedAt,
      Value<int> rowid,
    });

class $$JournalLinksTableFilterComposer
    extends Composer<_$AppDatabase, $JournalLinksTable> {
  $$JournalLinksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkTypeId => $composableBuilder(
    column: $table.linkTypeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkTypeName => $composableBuilder(
    column: $table.linkTypeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get inwardLabel => $composableBuilder(
    column: $table.inwardLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outwardLabel => $composableBuilder(
    column: $table.outwardLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get inwardId => $composableBuilder(
    column: $table.inwardId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outwardId => $composableBuilder(
    column: $table.outwardId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$JournalLinksTableOrderingComposer
    extends Composer<_$AppDatabase, $JournalLinksTable> {
  $$JournalLinksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkTypeId => $composableBuilder(
    column: $table.linkTypeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkTypeName => $composableBuilder(
    column: $table.linkTypeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get inwardLabel => $composableBuilder(
    column: $table.inwardLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outwardLabel => $composableBuilder(
    column: $table.outwardLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get inwardId => $composableBuilder(
    column: $table.inwardId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outwardId => $composableBuilder(
    column: $table.outwardId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$JournalLinksTableAnnotationComposer
    extends Composer<_$AppDatabase, $JournalLinksTable> {
  $$JournalLinksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get linkTypeId => $composableBuilder(
    column: $table.linkTypeId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linkTypeName => $composableBuilder(
    column: $table.linkTypeName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get inwardLabel => $composableBuilder(
    column: $table.inwardLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get outwardLabel => $composableBuilder(
    column: $table.outwardLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get inwardId =>
      $composableBuilder(column: $table.inwardId, builder: (column) => column);

  GeneratedColumn<String> get outwardId =>
      $composableBuilder(column: $table.outwardId, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);
}

class $$JournalLinksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JournalLinksTable,
          JournalLink,
          $$JournalLinksTableFilterComposer,
          $$JournalLinksTableOrderingComposer,
          $$JournalLinksTableAnnotationComposer,
          $$JournalLinksTableCreateCompanionBuilder,
          $$JournalLinksTableUpdateCompanionBuilder,
          (
            JournalLink,
            BaseReferences<_$AppDatabase, $JournalLinksTable, JournalLink>,
          ),
          JournalLink,
          PrefetchHooks Function()
        > {
  $$JournalLinksTableTableManager(_$AppDatabase db, $JournalLinksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JournalLinksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JournalLinksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JournalLinksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> linkTypeId = const Value.absent(),
                Value<String> linkTypeName = const Value.absent(),
                Value<String?> inwardLabel = const Value.absent(),
                Value<String?> outwardLabel = const Value.absent(),
                Value<String> inwardId = const Value.absent(),
                Value<String> outwardId = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JournalLinksCompanion(
                id: id,
                linkTypeId: linkTypeId,
                linkTypeName: linkTypeName,
                inwardLabel: inwardLabel,
                outwardLabel: outwardLabel,
                inwardId: inwardId,
                outwardId: outwardId,
                notes: notes,
                updatedAt: updatedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> linkTypeId = const Value.absent(),
                required String linkTypeName,
                Value<String?> inwardLabel = const Value.absent(),
                Value<String?> outwardLabel = const Value.absent(),
                required String inwardId,
                required String outwardId,
                Value<String?> notes = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JournalLinksCompanion.insert(
                id: id,
                linkTypeId: linkTypeId,
                linkTypeName: linkTypeName,
                inwardLabel: inwardLabel,
                outwardLabel: outwardLabel,
                inwardId: inwardId,
                outwardId: outwardId,
                notes: notes,
                updatedAt: updatedAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$JournalLinksTable, JournalLink>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $JournalLinksTable,
                    JournalLink
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$JournalLinksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JournalLinksTable,
      JournalLink,
      $$JournalLinksTableFilterComposer,
      $$JournalLinksTableOrderingComposer,
      $$JournalLinksTableAnnotationComposer,
      $$JournalLinksTableCreateCompanionBuilder,
      $$JournalLinksTableUpdateCompanionBuilder,
      (
        JournalLink,
        BaseReferences<_$AppDatabase, $JournalLinksTable, JournalLink>,
      ),
      JournalLink,
      PrefetchHooks Function()
    >;
typedef $$AttachmentsTableCreateCompanionBuilder =
    AttachmentsCompanion Function({
      required String localId,
      Value<String?> remoteId,
      Value<String> attachableType,
      required String attachableId,
      required String filename,
      Value<String?> title,
      Value<String?> notes,
      Value<String?> mime,
      Value<int?> size,
      Value<String?> downloadUrl,
      Value<String?> localPath,
      Value<String> syncState,
      Value<String?> lastError,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$AttachmentsTableUpdateCompanionBuilder =
    AttachmentsCompanion Function({
      Value<String> localId,
      Value<String?> remoteId,
      Value<String> attachableType,
      Value<String> attachableId,
      Value<String> filename,
      Value<String?> title,
      Value<String?> notes,
      Value<String?> mime,
      Value<int?> size,
      Value<String?> downloadUrl,
      Value<String?> localPath,
      Value<String> syncState,
      Value<String?> lastError,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$AttachmentsTableFilterComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get localId => $composableBuilder(
    column: $table.localId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attachableType => $composableBuilder(
    column: $table.attachableType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attachableId => $composableBuilder(
    column: $table.attachableId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filename => $composableBuilder(
    column: $table.filename,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mime => $composableBuilder(
    column: $table.mime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get downloadUrl => $composableBuilder(
    column: $table.downloadUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncState => $composableBuilder(
    column: $table.syncState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AttachmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get localId => $composableBuilder(
    column: $table.localId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attachableType => $composableBuilder(
    column: $table.attachableType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attachableId => $composableBuilder(
    column: $table.attachableId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filename => $composableBuilder(
    column: $table.filename,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mime => $composableBuilder(
    column: $table.mime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get downloadUrl => $composableBuilder(
    column: $table.downloadUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncState => $composableBuilder(
    column: $table.syncState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AttachmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get localId =>
      $composableBuilder(column: $table.localId, builder: (column) => column);

  GeneratedColumn<String> get remoteId =>
      $composableBuilder(column: $table.remoteId, builder: (column) => column);

  GeneratedColumn<String> get attachableType => $composableBuilder(
    column: $table.attachableType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attachableId => $composableBuilder(
    column: $table.attachableId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get filename =>
      $composableBuilder(column: $table.filename, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get mime =>
      $composableBuilder(column: $table.mime, builder: (column) => column);

  GeneratedColumn<int> get size =>
      $composableBuilder(column: $table.size, builder: (column) => column);

  GeneratedColumn<String> get downloadUrl => $composableBuilder(
    column: $table.downloadUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<String> get syncState =>
      $composableBuilder(column: $table.syncState, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AttachmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AttachmentsTable,
          Attachment,
          $$AttachmentsTableFilterComposer,
          $$AttachmentsTableOrderingComposer,
          $$AttachmentsTableAnnotationComposer,
          $$AttachmentsTableCreateCompanionBuilder,
          $$AttachmentsTableUpdateCompanionBuilder,
          (
            Attachment,
            BaseReferences<_$AppDatabase, $AttachmentsTable, Attachment>,
          ),
          Attachment,
          PrefetchHooks Function()
        > {
  $$AttachmentsTableTableManager(_$AppDatabase db, $AttachmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttachmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttachmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttachmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> localId = const Value.absent(),
                Value<String?> remoteId = const Value.absent(),
                Value<String> attachableType = const Value.absent(),
                Value<String> attachableId = const Value.absent(),
                Value<String> filename = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> mime = const Value.absent(),
                Value<int?> size = const Value.absent(),
                Value<String?> downloadUrl = const Value.absent(),
                Value<String?> localPath = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttachmentsCompanion(
                localId: localId,
                remoteId: remoteId,
                attachableType: attachableType,
                attachableId: attachableId,
                filename: filename,
                title: title,
                notes: notes,
                mime: mime,
                size: size,
                downloadUrl: downloadUrl,
                localPath: localPath,
                syncState: syncState,
                lastError: lastError,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String localId,
                Value<String?> remoteId = const Value.absent(),
                Value<String> attachableType = const Value.absent(),
                required String attachableId,
                required String filename,
                Value<String?> title = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> mime = const Value.absent(),
                Value<int?> size = const Value.absent(),
                Value<String?> downloadUrl = const Value.absent(),
                Value<String?> localPath = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AttachmentsCompanion.insert(
                localId: localId,
                remoteId: remoteId,
                attachableType: attachableType,
                attachableId: attachableId,
                filename: filename,
                title: title,
                notes: notes,
                mime: mime,
                size: size,
                downloadUrl: downloadUrl,
                localPath: localPath,
                syncState: syncState,
                lastError: lastError,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AttachmentsTable, Attachment>(table),
                  BaseReferences<_$AppDatabase, $AttachmentsTable, Attachment>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AttachmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AttachmentsTable,
      Attachment,
      $$AttachmentsTableFilterComposer,
      $$AttachmentsTableOrderingComposer,
      $$AttachmentsTableAnnotationComposer,
      $$AttachmentsTableCreateCompanionBuilder,
      $$AttachmentsTableUpdateCompanionBuilder,
      (
        Attachment,
        BaseReferences<_$AppDatabase, $AttachmentsTable, Attachment>,
      ),
      Attachment,
      PrefetchHooks Function()
    >;
typedef $$TransactionsTableCreateCompanionBuilder =
    TransactionsCompanion Function({
      required String localId,
      Value<String?> externalId,
      Value<String?> remoteId,
      Value<String?> transactionJournalId,
      required String type,
      required DateTime date,
      required int amountMinor,
      Value<int?> pcAmountMinor,
      Value<int?> foreignAmountMinor,
      Value<String?> currencyId,
      required String currencyCode,
      required String currencySymbol,
      Value<int> currencyDecimalPlaces,
      Value<String?> foreignCurrencyCode,
      Value<String?> foreignCurrencySymbol,
      Value<int?> foreignCurrencyDecimalPlaces,
      Value<String?> primaryCurrencyId,
      Value<String?> primaryCurrencyCode,
      Value<String?> primaryCurrencySymbol,
      Value<int?> primaryCurrencyDecimalPlaces,
      Value<String?> sourceId,
      Value<String?> sourceName,
      Value<String?> sourceType,
      Value<String?> destinationId,
      Value<String?> destinationName,
      Value<String?> destinationType,
      Value<String?> categoryId,
      Value<String?> categoryName,
      Value<String?> budgetId,
      Value<String?> budgetName,
      Value<String?> piggyBankId,
      Value<String?> piggyBankName,
      required String description,
      Value<String?> notes,
      Value<String?> tagsJson,
      Value<bool> reconciled,
      Value<bool> isDeleted,
      Value<int> splitCount,
      Value<String> syncState,
      Value<String?> lastError,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$TransactionsTableUpdateCompanionBuilder =
    TransactionsCompanion Function({
      Value<String> localId,
      Value<String?> externalId,
      Value<String?> remoteId,
      Value<String?> transactionJournalId,
      Value<String> type,
      Value<DateTime> date,
      Value<int> amountMinor,
      Value<int?> pcAmountMinor,
      Value<int?> foreignAmountMinor,
      Value<String?> currencyId,
      Value<String> currencyCode,
      Value<String> currencySymbol,
      Value<int> currencyDecimalPlaces,
      Value<String?> foreignCurrencyCode,
      Value<String?> foreignCurrencySymbol,
      Value<int?> foreignCurrencyDecimalPlaces,
      Value<String?> primaryCurrencyId,
      Value<String?> primaryCurrencyCode,
      Value<String?> primaryCurrencySymbol,
      Value<int?> primaryCurrencyDecimalPlaces,
      Value<String?> sourceId,
      Value<String?> sourceName,
      Value<String?> sourceType,
      Value<String?> destinationId,
      Value<String?> destinationName,
      Value<String?> destinationType,
      Value<String?> categoryId,
      Value<String?> categoryName,
      Value<String?> budgetId,
      Value<String?> budgetName,
      Value<String?> piggyBankId,
      Value<String?> piggyBankName,
      Value<String> description,
      Value<String?> notes,
      Value<String?> tagsJson,
      Value<bool> reconciled,
      Value<bool> isDeleted,
      Value<int> splitCount,
      Value<String> syncState,
      Value<String?> lastError,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$TransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get localId => $composableBuilder(
    column: $table.localId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionJournalId => $composableBuilder(
    column: $table.transactionJournalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pcAmountMinor => $composableBuilder(
    column: $table.pcAmountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get foreignAmountMinor => $composableBuilder(
    column: $table.foreignAmountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyId => $composableBuilder(
    column: $table.currencyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currencyDecimalPlaces => $composableBuilder(
    column: $table.currencyDecimalPlaces,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foreignCurrencyCode => $composableBuilder(
    column: $table.foreignCurrencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foreignCurrencySymbol => $composableBuilder(
    column: $table.foreignCurrencySymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get foreignCurrencyDecimalPlaces => $composableBuilder(
    column: $table.foreignCurrencyDecimalPlaces,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primaryCurrencyId => $composableBuilder(
    column: $table.primaryCurrencyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primaryCurrencyCode => $composableBuilder(
    column: $table.primaryCurrencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primaryCurrencySymbol => $composableBuilder(
    column: $table.primaryCurrencySymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get primaryCurrencyDecimalPlaces => $composableBuilder(
    column: $table.primaryCurrencyDecimalPlaces,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destinationId => $composableBuilder(
    column: $table.destinationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destinationName => $composableBuilder(
    column: $table.destinationName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destinationType => $composableBuilder(
    column: $table.destinationType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryName => $composableBuilder(
    column: $table.categoryName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get budgetId => $composableBuilder(
    column: $table.budgetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get budgetName => $composableBuilder(
    column: $table.budgetName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get piggyBankId => $composableBuilder(
    column: $table.piggyBankId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get piggyBankName => $composableBuilder(
    column: $table.piggyBankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reconciled => $composableBuilder(
    column: $table.reconciled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get splitCount => $composableBuilder(
    column: $table.splitCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncState => $composableBuilder(
    column: $table.syncState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get localId => $composableBuilder(
    column: $table.localId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionJournalId => $composableBuilder(
    column: $table.transactionJournalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pcAmountMinor => $composableBuilder(
    column: $table.pcAmountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get foreignAmountMinor => $composableBuilder(
    column: $table.foreignAmountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyId => $composableBuilder(
    column: $table.currencyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currencyDecimalPlaces => $composableBuilder(
    column: $table.currencyDecimalPlaces,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foreignCurrencyCode => $composableBuilder(
    column: $table.foreignCurrencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foreignCurrencySymbol => $composableBuilder(
    column: $table.foreignCurrencySymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get foreignCurrencyDecimalPlaces => $composableBuilder(
    column: $table.foreignCurrencyDecimalPlaces,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryCurrencyId => $composableBuilder(
    column: $table.primaryCurrencyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryCurrencyCode => $composableBuilder(
    column: $table.primaryCurrencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryCurrencySymbol => $composableBuilder(
    column: $table.primaryCurrencySymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get primaryCurrencyDecimalPlaces => $composableBuilder(
    column: $table.primaryCurrencyDecimalPlaces,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destinationId => $composableBuilder(
    column: $table.destinationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destinationName => $composableBuilder(
    column: $table.destinationName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destinationType => $composableBuilder(
    column: $table.destinationType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryName => $composableBuilder(
    column: $table.categoryName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get budgetId => $composableBuilder(
    column: $table.budgetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get budgetName => $composableBuilder(
    column: $table.budgetName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get piggyBankId => $composableBuilder(
    column: $table.piggyBankId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get piggyBankName => $composableBuilder(
    column: $table.piggyBankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reconciled => $composableBuilder(
    column: $table.reconciled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get splitCount => $composableBuilder(
    column: $table.splitCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncState => $composableBuilder(
    column: $table.syncState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get localId =>
      $composableBuilder(column: $table.localId, builder: (column) => column);

  GeneratedColumn<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remoteId =>
      $composableBuilder(column: $table.remoteId, builder: (column) => column);

  GeneratedColumn<String> get transactionJournalId => $composableBuilder(
    column: $table.transactionJournalId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pcAmountMinor => $composableBuilder(
    column: $table.pcAmountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get foreignAmountMinor => $composableBuilder(
    column: $table.foreignAmountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyId => $composableBuilder(
    column: $table.currencyId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currencyDecimalPlaces => $composableBuilder(
    column: $table.currencyDecimalPlaces,
    builder: (column) => column,
  );

  GeneratedColumn<String> get foreignCurrencyCode => $composableBuilder(
    column: $table.foreignCurrencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get foreignCurrencySymbol => $composableBuilder(
    column: $table.foreignCurrencySymbol,
    builder: (column) => column,
  );

  GeneratedColumn<int> get foreignCurrencyDecimalPlaces => $composableBuilder(
    column: $table.foreignCurrencyDecimalPlaces,
    builder: (column) => column,
  );

  GeneratedColumn<String> get primaryCurrencyId => $composableBuilder(
    column: $table.primaryCurrencyId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get primaryCurrencyCode => $composableBuilder(
    column: $table.primaryCurrencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get primaryCurrencySymbol => $composableBuilder(
    column: $table.primaryCurrencySymbol,
    builder: (column) => column,
  );

  GeneratedColumn<int> get primaryCurrencyDecimalPlaces => $composableBuilder(
    column: $table.primaryCurrencyDecimalPlaces,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceId =>
      $composableBuilder(column: $table.sourceId, builder: (column) => column);

  GeneratedColumn<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destinationId => $composableBuilder(
    column: $table.destinationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destinationName => $composableBuilder(
    column: $table.destinationName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destinationType => $composableBuilder(
    column: $table.destinationType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoryName => $composableBuilder(
    column: $table.categoryName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get budgetId =>
      $composableBuilder(column: $table.budgetId, builder: (column) => column);

  GeneratedColumn<String> get budgetName => $composableBuilder(
    column: $table.budgetName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get piggyBankId => $composableBuilder(
    column: $table.piggyBankId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get piggyBankName => $composableBuilder(
    column: $table.piggyBankName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get tagsJson =>
      $composableBuilder(column: $table.tagsJson, builder: (column) => column);

  GeneratedColumn<bool> get reconciled => $composableBuilder(
    column: $table.reconciled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<int> get splitCount => $composableBuilder(
    column: $table.splitCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncState =>
      $composableBuilder(column: $table.syncState, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$TransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionsTable,
          Transaction,
          $$TransactionsTableFilterComposer,
          $$TransactionsTableOrderingComposer,
          $$TransactionsTableAnnotationComposer,
          $$TransactionsTableCreateCompanionBuilder,
          $$TransactionsTableUpdateCompanionBuilder,
          (
            Transaction,
            BaseReferences<_$AppDatabase, $TransactionsTable, Transaction>,
          ),
          Transaction,
          PrefetchHooks Function()
        > {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> localId = const Value.absent(),
                Value<String?> externalId = const Value.absent(),
                Value<String?> remoteId = const Value.absent(),
                Value<String?> transactionJournalId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<int?> pcAmountMinor = const Value.absent(),
                Value<int?> foreignAmountMinor = const Value.absent(),
                Value<String?> currencyId = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String> currencySymbol = const Value.absent(),
                Value<int> currencyDecimalPlaces = const Value.absent(),
                Value<String?> foreignCurrencyCode = const Value.absent(),
                Value<String?> foreignCurrencySymbol = const Value.absent(),
                Value<int?> foreignCurrencyDecimalPlaces = const Value.absent(),
                Value<String?> primaryCurrencyId = const Value.absent(),
                Value<String?> primaryCurrencyCode = const Value.absent(),
                Value<String?> primaryCurrencySymbol = const Value.absent(),
                Value<int?> primaryCurrencyDecimalPlaces = const Value.absent(),
                Value<String?> sourceId = const Value.absent(),
                Value<String?> sourceName = const Value.absent(),
                Value<String?> sourceType = const Value.absent(),
                Value<String?> destinationId = const Value.absent(),
                Value<String?> destinationName = const Value.absent(),
                Value<String?> destinationType = const Value.absent(),
                Value<String?> categoryId = const Value.absent(),
                Value<String?> categoryName = const Value.absent(),
                Value<String?> budgetId = const Value.absent(),
                Value<String?> budgetName = const Value.absent(),
                Value<String?> piggyBankId = const Value.absent(),
                Value<String?> piggyBankName = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> tagsJson = const Value.absent(),
                Value<bool> reconciled = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> splitCount = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransactionsCompanion(
                localId: localId,
                externalId: externalId,
                remoteId: remoteId,
                transactionJournalId: transactionJournalId,
                type: type,
                date: date,
                amountMinor: amountMinor,
                pcAmountMinor: pcAmountMinor,
                foreignAmountMinor: foreignAmountMinor,
                currencyId: currencyId,
                currencyCode: currencyCode,
                currencySymbol: currencySymbol,
                currencyDecimalPlaces: currencyDecimalPlaces,
                foreignCurrencyCode: foreignCurrencyCode,
                foreignCurrencySymbol: foreignCurrencySymbol,
                foreignCurrencyDecimalPlaces: foreignCurrencyDecimalPlaces,
                primaryCurrencyId: primaryCurrencyId,
                primaryCurrencyCode: primaryCurrencyCode,
                primaryCurrencySymbol: primaryCurrencySymbol,
                primaryCurrencyDecimalPlaces: primaryCurrencyDecimalPlaces,
                sourceId: sourceId,
                sourceName: sourceName,
                sourceType: sourceType,
                destinationId: destinationId,
                destinationName: destinationName,
                destinationType: destinationType,
                categoryId: categoryId,
                categoryName: categoryName,
                budgetId: budgetId,
                budgetName: budgetName,
                piggyBankId: piggyBankId,
                piggyBankName: piggyBankName,
                description: description,
                notes: notes,
                tagsJson: tagsJson,
                reconciled: reconciled,
                isDeleted: isDeleted,
                splitCount: splitCount,
                syncState: syncState,
                lastError: lastError,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String localId,
                Value<String?> externalId = const Value.absent(),
                Value<String?> remoteId = const Value.absent(),
                Value<String?> transactionJournalId = const Value.absent(),
                required String type,
                required DateTime date,
                required int amountMinor,
                Value<int?> pcAmountMinor = const Value.absent(),
                Value<int?> foreignAmountMinor = const Value.absent(),
                Value<String?> currencyId = const Value.absent(),
                required String currencyCode,
                required String currencySymbol,
                Value<int> currencyDecimalPlaces = const Value.absent(),
                Value<String?> foreignCurrencyCode = const Value.absent(),
                Value<String?> foreignCurrencySymbol = const Value.absent(),
                Value<int?> foreignCurrencyDecimalPlaces = const Value.absent(),
                Value<String?> primaryCurrencyId = const Value.absent(),
                Value<String?> primaryCurrencyCode = const Value.absent(),
                Value<String?> primaryCurrencySymbol = const Value.absent(),
                Value<int?> primaryCurrencyDecimalPlaces = const Value.absent(),
                Value<String?> sourceId = const Value.absent(),
                Value<String?> sourceName = const Value.absent(),
                Value<String?> sourceType = const Value.absent(),
                Value<String?> destinationId = const Value.absent(),
                Value<String?> destinationName = const Value.absent(),
                Value<String?> destinationType = const Value.absent(),
                Value<String?> categoryId = const Value.absent(),
                Value<String?> categoryName = const Value.absent(),
                Value<String?> budgetId = const Value.absent(),
                Value<String?> budgetName = const Value.absent(),
                Value<String?> piggyBankId = const Value.absent(),
                Value<String?> piggyBankName = const Value.absent(),
                required String description,
                Value<String?> notes = const Value.absent(),
                Value<String?> tagsJson = const Value.absent(),
                Value<bool> reconciled = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> splitCount = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => TransactionsCompanion.insert(
                localId: localId,
                externalId: externalId,
                remoteId: remoteId,
                transactionJournalId: transactionJournalId,
                type: type,
                date: date,
                amountMinor: amountMinor,
                pcAmountMinor: pcAmountMinor,
                foreignAmountMinor: foreignAmountMinor,
                currencyId: currencyId,
                currencyCode: currencyCode,
                currencySymbol: currencySymbol,
                currencyDecimalPlaces: currencyDecimalPlaces,
                foreignCurrencyCode: foreignCurrencyCode,
                foreignCurrencySymbol: foreignCurrencySymbol,
                foreignCurrencyDecimalPlaces: foreignCurrencyDecimalPlaces,
                primaryCurrencyId: primaryCurrencyId,
                primaryCurrencyCode: primaryCurrencyCode,
                primaryCurrencySymbol: primaryCurrencySymbol,
                primaryCurrencyDecimalPlaces: primaryCurrencyDecimalPlaces,
                sourceId: sourceId,
                sourceName: sourceName,
                sourceType: sourceType,
                destinationId: destinationId,
                destinationName: destinationName,
                destinationType: destinationType,
                categoryId: categoryId,
                categoryName: categoryName,
                budgetId: budgetId,
                budgetName: budgetName,
                piggyBankId: piggyBankId,
                piggyBankName: piggyBankName,
                description: description,
                notes: notes,
                tagsJson: tagsJson,
                reconciled: reconciled,
                isDeleted: isDeleted,
                splitCount: splitCount,
                syncState: syncState,
                lastError: lastError,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TransactionsTable, Transaction>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TransactionsTable,
                    Transaction
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionsTable,
      Transaction,
      $$TransactionsTableFilterComposer,
      $$TransactionsTableOrderingComposer,
      $$TransactionsTableAnnotationComposer,
      $$TransactionsTableCreateCompanionBuilder,
      $$TransactionsTableUpdateCompanionBuilder,
      (
        Transaction,
        BaseReferences<_$AppDatabase, $TransactionsTable, Transaction>,
      ),
      Transaction,
      PrefetchHooks Function()
    >;
typedef $$SyncQueueTableCreateCompanionBuilder = SyncQueueCompanion Function({
  required String id,
  required String entityType,
  required String entityLocalId,
  required String operation,
  required String payloadJson,
  Value<String> status,
  Value<int> attempts,
  Value<String?> lastError,
  Value<int?> lastStatusCode,
  Value<String?> externalId,
  Value<String?> remoteId,
  Value<String?> transactionJournalId,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> nextRetryAt,
  Value<int> rowid,
});
typedef $$SyncQueueTableUpdateCompanionBuilder = SyncQueueCompanion Function({
  Value<String> id,
  Value<String> entityType,
  Value<String> entityLocalId,
  Value<String> operation,
  Value<String> payloadJson,
  Value<String> status,
  Value<int> attempts,
  Value<String?> lastError,
  Value<int?> lastStatusCode,
  Value<String?> externalId,
  Value<String?> remoteId,
  Value<String?> transactionJournalId,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> nextRetryAt,
  Value<int> rowid,
});

class $$SyncQueueTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityLocalId => $composableBuilder(
    column: $table.entityLocalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastStatusCode => $composableBuilder(
    column: $table.lastStatusCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionJournalId => $composableBuilder(
    column: $table.transactionJournalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityLocalId => $composableBuilder(
    column: $table.entityLocalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastStatusCode => $composableBuilder(
    column: $table.lastStatusCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionJournalId => $composableBuilder(
    column: $table.transactionJournalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityLocalId => $composableBuilder(
    column: $table.entityLocalId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<int> get lastStatusCode => $composableBuilder(
    column: $table.lastStatusCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remoteId =>
      $composableBuilder(column: $table.remoteId, builder: (column) => column);

  GeneratedColumn<String> get transactionJournalId => $composableBuilder(
    column: $table.transactionJournalId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => column,
  );
}

class $$SyncQueueTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncQueueTable,
          SyncQueueData,
          $$SyncQueueTableFilterComposer,
          $$SyncQueueTableOrderingComposer,
          $$SyncQueueTableAnnotationComposer,
          $$SyncQueueTableCreateCompanionBuilder,
          $$SyncQueueTableUpdateCompanionBuilder,
          (
            SyncQueueData,
            BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>,
          ),
          SyncQueueData,
          PrefetchHooks Function()
        > {
  $$SyncQueueTableTableManager(_$AppDatabase db, $SyncQueueTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityLocalId = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int?> lastStatusCode = const Value.absent(),
                Value<String?> externalId = const Value.absent(),
                Value<String?> remoteId = const Value.absent(),
                Value<String?> transactionJournalId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> nextRetryAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncQueueCompanion(
                id: id,
                entityType: entityType,
                entityLocalId: entityLocalId,
                operation: operation,
                payloadJson: payloadJson,
                status: status,
                attempts: attempts,
                lastError: lastError,
                lastStatusCode: lastStatusCode,
                externalId: externalId,
                remoteId: remoteId,
                transactionJournalId: transactionJournalId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                nextRetryAt: nextRetryAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String entityType,
                required String entityLocalId,
                required String operation,
                required String payloadJson,
                Value<String> status = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int?> lastStatusCode = const Value.absent(),
                Value<String?> externalId = const Value.absent(),
                Value<String?> remoteId = const Value.absent(),
                Value<String?> transactionJournalId = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> nextRetryAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncQueueCompanion.insert(
                id: id,
                entityType: entityType,
                entityLocalId: entityLocalId,
                operation: operation,
                payloadJson: payloadJson,
                status: status,
                attempts: attempts,
                lastError: lastError,
                lastStatusCode: lastStatusCode,
                externalId: externalId,
                remoteId: remoteId,
                transactionJournalId: transactionJournalId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                nextRetryAt: nextRetryAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncQueueTable, SyncQueueData>(table),
                  BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncQueueTable,
      SyncQueueData,
      $$SyncQueueTableFilterComposer,
      $$SyncQueueTableOrderingComposer,
      $$SyncQueueTableAnnotationComposer,
      $$SyncQueueTableCreateCompanionBuilder,
      $$SyncQueueTableUpdateCompanionBuilder,
      (
        SyncQueueData,
        BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>,
      ),
      SyncQueueData,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String key,
      required String value,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion(
                key: key,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                key: key,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSetting>(table),
                  BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CurrenciesTableTableManager get currencies =>
      $$CurrenciesTableTableManager(_db, _db.currencies);
  $$AccountsTableTableManager get accounts =>
      $$AccountsTableTableManager(_db, _db.accounts);
  $$AccountMetaTableTableManager get accountMeta =>
      $$AccountMetaTableTableManager(_db, _db.accountMeta);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$BudgetsTableTableManager get budgets =>
      $$BudgetsTableTableManager(_db, _db.budgets);
  $$BudgetLimitsTableTableManager get budgetLimits =>
      $$BudgetLimitsTableTableManager(_db, _db.budgetLimits);
  $$BillsTableTableManager get bills =>
      $$BillsTableTableManager(_db, _db.bills);
  $$PiggyBanksTableTableManager get piggyBanks =>
      $$PiggyBanksTableTableManager(_db, _db.piggyBanks);
  $$TagsTableTableManager get tags => $$TagsTableTableManager(_db, _db.tags);
  $$JournalLinksTableTableManager get journalLinks =>
      $$JournalLinksTableTableManager(_db, _db.journalLinks);
  $$AttachmentsTableTableManager get attachments =>
      $$AttachmentsTableTableManager(_db, _db.attachments);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$SyncQueueTableTableManager get syncQueue =>
      $$SyncQueueTableTableManager(_db, _db.syncQueue);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
