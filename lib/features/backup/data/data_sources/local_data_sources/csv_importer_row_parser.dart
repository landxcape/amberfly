part of 'csv_importer.dart';

const Set<String> _supportedCsvTypes = <String>{
  TransactionTypes.withdrawal,
  TransactionTypes.deposit,
  TransactionTypes.transfer,
  TransactionTypes.reconciliation,
};

({
  int totalDataRows,
  int skippedCount,
  List<_ParsedCsvRow> parsedRows,
  List<CsvImportPlannedRow> plannedRows,
  List<String> warnings,
}) _parseCsvRows({
  required String rawCsv,
  required CsvImportConfig activeConfig,
  required String currencyCode,
  required String currencySymbol,
  required int currencyDecimalPlaces,
  required Map<String, int> currencyDecimalsByCode,
  required Map<String, String> currencySymbolsByCode,
}) {
  final cleaned = rawCsv.startsWith('\uFEFF') ? rawCsv.substring(1) : rawCsv;
  if (cleaned.trim().isEmpty) {
    throw const FormatException('CSV content is empty.');
  }

  // `csv` v9 treats whitespace after a closing quote before `\n` as an unclosed
  // field; strip trailing horizontal whitespace after closing quotes.
  final normalized = cleaned.replaceAll(RegExp(r'"[ \t]+(?=\r?\n|$)'), '"');
  final decodedRows = Csv(autoDetect: false).decode(normalized);
  if (decodedRows.isEmpty) {
    throw const FormatException('CSV content has no header row.');
  }

  final headerIndex = <String, int>{};
  final rawHeaders = decodedRows.first;
  for (var i = 0; i < rawHeaders.length; i++) {
    final key = rawHeaders[i].toString().trim().toLowerCase();
    if (key.isNotEmpty) {
      headerIndex[key] = i;
    }
  }

  final missingHeaders = activeConfig.requiredHeaders
      .where((h) => !headerIndex.containsKey(h))
      .toList();
  if (missingHeaders.isNotEmpty) {
    throw FormatException(
      'Missing required CSV column(s): ${missingHeaders.join(', ')}.',
    );
  }

  final typeMapLower = <String, String>{
    for (final entry in activeConfig.typeMapping.entries)
      entry.key.trim().toLowerCase(): entry.value.trim().toLowerCase(),
  };
  final emptyCatsLower = activeConfig.emptyCategoryValues
      .map((e) => e.trim().toLowerCase())
      .toSet();
  final reconCatsLower = activeConfig.reconciliationCategories
      .map((e) => e.trim().toLowerCase())
      .toSet();
  final expCatAliasesLower = _lowerKeyMap(activeConfig.expenseCategoryAliases);
  final expAcctAliasesLower = _lowerKeyMap(activeConfig.expenseAccountAliases);
  final revAcctAliasesLower = _lowerKeyMap(activeConfig.revenueAccountAliases);

  final warnings = <String>[];
  final plannedRows = <CsvImportPlannedRow>[];
  final parsedRows = <_ParsedCsvRow>[];
  var totalDataRows = 0;
  var skippedCount = 0;

  final decimalsByUpper = <String, int>{
    for (final entry in currencyDecimalsByCode.entries)
      entry.key.toUpperCase(): entry.value,
  };
  final symbolsByUpper = <String, String>{
    for (final entry in currencySymbolsByCode.entries)
      entry.key.toUpperCase(): entry.value,
  };
  final primaryCurrencyUpper = currencyCode.toUpperCase();

  final cols = activeConfig.columns;

  for (var i = 1; i < decodedRows.length; i++) {
    final raw = decodedRows[i];
    if (raw.every((cell) => cell.toString().trim().isEmpty)) continue;
    totalDataRows++;
    final rowNumber = i + 1;

    String cell(String? header, {String? fallbackHeader}) {
      final key = header?.trim().toLowerCase();
      var idx = key != null && key.isNotEmpty ? headerIndex[key] : null;
      if (idx == null && fallbackHeader != null) {
        idx = headerIndex[fallbackHeader.trim().toLowerCase()];
      }
      if (idx == null || idx >= raw.length) return '';
      return raw[idx].toString().trim();
    }

    final typeRawCell = cell(cols.type);
    final typeMapped =
        typeMapLower[typeRawCell.toLowerCase()] ?? typeRawCell.toLowerCase();
    final dateRaw = cell(cols.date);
    final amountRaw = cell(cols.amount);
    final rowCurrencyRaw = cell(cols.currencyCode);
    final rowCurrencyUpper = rowCurrencyRaw.toUpperCase();
    final rowCurrencyCode =
        rowCurrencyRaw.isEmpty ? currencyCode : rowCurrencyUpper;
    final lookupCode = rowCurrencyCode.toUpperCase();
    final rowDecimals = decimalsByUpper[lookupCode] ?? currencyDecimalPlaces;
    final rowSymbol = symbolsByUpper[lookupCode] ??
        (lookupCode == primaryCurrencyUpper ? currencySymbol : rowCurrencyCode);
    final categoryCell = cell(cols.categoryName, fallbackHeader: 'category');
    final descriptionRaw = cell(cols.description);
    final notesRaw = cell(cols.notes);
    final externalIdRaw = cell(cols.externalId);
    final tagsRaw = cell(cols.tags);

    final parsedDate = _parseCsvDateWithLocalDay(
      dateRaw,
      dateFormat: activeConfig.dateFormat,
    );
    if (parsedDate == null) {
      skippedCount++;
      final msg = 'Row $rowNumber: invalid date "$dateRaw".';
      warnings.add(msg);
      plannedRows.add(
        _skippedCsvRow(
          rowNumber: rowNumber,
          date: DateTime.utc(1970),
          type: TransactionTypes.withdrawal,
          amountMinor: 0,
          currencyCode: rowCurrencyCode,
          currencySymbol: rowSymbol,
          currencyDecimalPlaces: rowDecimals,
          description: descriptionRaw.isNotEmpty ? descriptionRaw : dateRaw,
          warning: msg,
        ),
      );
      continue;
    }
    final dt = parsedDate.utc;

    if (dt.year < FireflyTextUtils.minYear) {
      skippedCount++;
      final msg =
          'Row $rowNumber: date year ${dt.year} is before ${FireflyTextUtils.minYear}.';
      warnings.add(msg);
      plannedRows.add(
        _skippedCsvRow(
          rowNumber: rowNumber,
          date: dt,
          type: TransactionTypes.withdrawal,
          amountMinor: 0,
          currencyCode: rowCurrencyCode,
          currencySymbol: rowSymbol,
          currencyDecimalPlaces: rowDecimals,
          description: descriptionRaw.isNotEmpty ? descriptionRaw : dateRaw,
          warning: msg,
        ),
      );
      continue;
    }

    if (rowCurrencyRaw.isNotEmpty &&
        decimalsByUpper.isNotEmpty &&
        rowCurrencyUpper != primaryCurrencyUpper &&
        !decimalsByUpper.containsKey(rowCurrencyUpper)) {
      skippedCount++;
      final msg = 'Row $rowNumber: unknown currency "$rowCurrencyRaw".';
      warnings.add(msg);
      plannedRows.add(
        _skippedCsvRow(
          rowNumber: rowNumber,
          date: dt,
          type: TransactionTypes.withdrawal,
          amountMinor: 0,
          currencyCode: rowCurrencyCode,
          currencySymbol: rowSymbol,
          currencyDecimalPlaces: rowDecimals,
          description:
              descriptionRaw.isNotEmpty ? descriptionRaw : rowCurrencyRaw,
          warning: msg,
        ),
      );
      continue;
    }

    final parsedMinor = MoneyUtils.parseToMinor(
      amountRaw,
      decimalPlaces: rowDecimals,
    );
    if (parsedMinor == null) {
      skippedCount++;
      final msg = 'Row $rowNumber: invalid amount "$amountRaw".';
      warnings.add(msg);
      plannedRows.add(
        _skippedCsvRow(
          rowNumber: rowNumber,
          date: dt,
          type: TransactionTypes.withdrawal,
          amountMinor: 0,
          currencyCode: rowCurrencyCode,
          currencySymbol: rowSymbol,
          currencyDecimalPlaces: rowDecimals,
          description: descriptionRaw.isNotEmpty ? descriptionRaw : amountRaw,
          warning: msg,
        ),
      );
      continue;
    }
    final amountMinor = parsedMinor.abs();

    if (amountMinor <= 0) {
      skippedCount++;
      final msg = 'Row $rowNumber: amount must be greater than zero.';
      warnings.add(msg);
      plannedRows.add(
        _skippedCsvRow(
          rowNumber: rowNumber,
          date: dt,
          type: TransactionTypes.withdrawal,
          amountMinor: 0,
          currencyCode: rowCurrencyCode,
          currencySymbol: rowSymbol,
          currencyDecimalPlaces: rowDecimals,
          description: descriptionRaw.isNotEmpty ? descriptionRaw : amountRaw,
          warning: msg,
        ),
      );
      continue;
    }

    if (!FireflyTextUtils.isAmountWithinLimit(
      amountMinor,
      decimalPlaces: rowDecimals,
    )) {
      skippedCount++;
      final msg =
          'Row $rowNumber: amount "$amountRaw" exceeds maximum allowed limit.';
      warnings.add(msg);
      plannedRows.add(
        _skippedCsvRow(
          rowNumber: rowNumber,
          date: dt,
          type: TransactionTypes.withdrawal,
          amountMinor: amountMinor,
          currencyCode: rowCurrencyCode,
          currencySymbol: rowSymbol,
          currencyDecimalPlaces: rowDecimals,
          description: descriptionRaw.isNotEmpty ? descriptionRaw : amountRaw,
          warning: msg,
        ),
      );
      continue;
    }

    if (!_supportedCsvTypes.contains(typeMapped)) {
      skippedCount++;
      final msg = 'Row $rowNumber: unsupported type "$typeRawCell".';
      warnings.add(msg);
      plannedRows.add(
        _skippedCsvRow(
          rowNumber: rowNumber,
          date: dt,
          type: TransactionTypes.withdrawal,
          amountMinor: amountMinor,
          currencyCode: rowCurrencyCode,
          currencySymbol: rowSymbol,
          currencyDecimalPlaces: rowDecimals,
          description: descriptionRaw.isNotEmpty ? descriptionRaw : typeRawCell,
          warning: msg,
        ),
      );
      continue;
    }

    var txType = typeMapped;
    var sourceName = cols.usesSingleAccountColumn ? '' : cell(cols.sourceName);
    var destinationName =
        cols.usesSingleAccountColumn ? '' : cell(cols.destinationName);
    final singleAccount =
        cols.usesSingleAccountColumn ? cell(cols.account) : '';

    if (cols.usesSingleAccountColumn) {
      if (txType == TransactionTypes.transfer) {
        final delim = activeConfig.transferDelimiter;
        final idx = delim.isNotEmpty ? singleAccount.indexOf(delim) : -1;
        if (idx == -1) {
          skippedCount++;
          final msg =
              'Row $rowNumber: transfer missing "$delim" in "$singleAccount".';
          warnings.add(msg);
          plannedRows.add(
            _skippedCsvRow(
              rowNumber: rowNumber,
              date: dt,
              type: txType,
              amountMinor: amountMinor,
              currencyCode: rowCurrencyCode,
              currencySymbol: rowSymbol,
              currencyDecimalPlaces: rowDecimals,
              description:
                  descriptionRaw.isNotEmpty ? descriptionRaw : 'Transfer',
              notes: notesRaw.isEmpty ? null : notesRaw,
              warning: msg,
            ),
          );
          continue;
        }
        sourceName = singleAccount.substring(0, idx).trim();
        destinationName = singleAccount.substring(idx + delim.length).trim();
      } else if (txType == TransactionTypes.deposit) {
        destinationName = singleAccount;
      } else if (txType == TransactionTypes.withdrawal) {
        sourceName = singleAccount;
      }
    }

    // Strict validation on transfer endpoints (never default to Cash or guess).
    if (txType == TransactionTypes.transfer &&
        (sourceName.isEmpty || destinationName.isEmpty)) {
      skippedCount++;
      final msg =
          'Row $rowNumber: transfer requires both source_name and destination_name.';
      warnings.add(msg);
      plannedRows.add(
        _skippedCsvRow(
          rowNumber: rowNumber,
          date: dt,
          type: txType,
          amountMinor: amountMinor,
          currencyCode: rowCurrencyCode,
          currencySymbol: rowSymbol,
          currencyDecimalPlaces: rowDecimals,
          sourceName: sourceName,
          destinationName: destinationName,
          description: descriptionRaw.isNotEmpty ? descriptionRaw : 'Transfer',
          notes: notesRaw.isEmpty ? null : notesRaw,
          warning: msg,
        ),
      );
      continue;
    }

    var rawCategory =
        emptyCatsLower.contains(categoryCell.toLowerCase()) ? '' : categoryCell;
    final notes = notesRaw.isEmpty ? null : notesRaw;
    final rowTags = _parseCsvTags(tagsRaw).toList();

    // Apply user-configured conditional rules before reconciliation/alias resolution.
    for (final rule in activeConfig.rules) {
      if (_matchesCsvRule(
        rule.when,
        localDay: parsedDate.localDay,
        type: txType,
        category: rawCategory,
        amountMinor: amountMinor,
        decimals: rowDecimals,
        notes: notesRaw,
      )) {
        final then = rule.then;
        if (then.setType != null &&
            _supportedCsvTypes.contains(then.setType)) {
          txType = then.setType!;
        }
        if (then.setCategory != null) {
          rawCategory = then.setCategory!;
        }
        if (then.setSourceName != null) {
          sourceName = then.setSourceName!;
        }
        if (then.setDestinationName != null) {
          destinationName = then.setDestinationName!;
        }
        for (final tag in then.addTags) {
          if (!rowTags.contains(tag)) {
            rowTags.add(tag);
          }
        }
      }
    }

    // Convert configured reconciliation categories (e.g. Balance Adjustment).
    String? resolvedCategoryName;
    String? autoDescription;
    if ((txType == TransactionTypes.deposit ||
            txType == TransactionTypes.withdrawal) &&
        rawCategory.isNotEmpty &&
        reconCatsLower.contains(rawCategory.toLowerCase())) {
      final wasDeposit = txType == TransactionTypes.deposit;
      final acct = wasDeposit ? destinationName : sourceName;
      final reconCounterparty = '$acct reconciliation ($rowCurrencyCode)';
      txType = TransactionTypes.reconciliation;
      if (wasDeposit) {
        sourceName = reconCounterparty;
        destinationName = acct;
        autoDescription = 'Balance Adjustment Income';
      } else {
        sourceName = acct;
        destinationName = reconCounterparty;
        autoDescription = 'Balance Adjustment';
      }
      resolvedCategoryName = null;
    } else if (txType == TransactionTypes.reconciliation) {
      resolvedCategoryName = null;
    } else if (txType == TransactionTypes.deposit) {
      if (sourceName.isEmpty) {
        sourceName = rawCategory.isNotEmpty
            ? (revAcctAliasesLower[rawCategory.toLowerCase()] ?? rawCategory)
            : activeConfig.defaultDepositSource;
      }
      resolvedCategoryName = rawCategory.isEmpty ? null : rawCategory;
      autoDescription =
          rawCategory.isNotEmpty ? '$rawCategory Income' : 'Income Deposit';
    } else if (txType == TransactionTypes.withdrawal) {
      final normCat = rawCategory.isEmpty
          ? ''
          : (expCatAliasesLower[rawCategory.toLowerCase()] ?? rawCategory);
      if (destinationName.isEmpty) {
        destinationName = rawCategory.isNotEmpty
            ? (expAcctAliasesLower[rawCategory.toLowerCase()] ??
                (normCat.isNotEmpty
                    ? normCat
                    : activeConfig.defaultWithdrawalDestination))
            : activeConfig.defaultWithdrawalDestination;
      }
      resolvedCategoryName = normCat.isEmpty ? null : normCat;
      autoDescription = normCat.isNotEmpty ? normCat : 'Expense';
    } else {
      resolvedCategoryName = rawCategory.isEmpty ? null : rawCategory;
      autoDescription = 'Transfer $sourceName to $destinationName';
    }

    final description = descriptionRaw.isNotEmpty
        ? FireflyTextUtils.clampDescription(descriptionRaw)
        : (notes != null && notes.trim().isNotEmpty
            ? FireflyTextUtils.deriveDescriptionFromNotes(notes)
            : FireflyTextUtils.clampDescription(autoDescription ?? txType));

    final clampedNotesRaw =
        notes == null ? null : FireflyTextUtils.clampNotes(notes);
    final finalNotes = (clampedNotesRaw == null || clampedNotesRaw.isEmpty)
        ? null
        : clampedNotesRaw;
    final clampedExternalRaw = externalIdRaw.isEmpty
        ? null
        : FireflyTextUtils.clampShortName(externalIdRaw);
    final finalExternalId =
        (clampedExternalRaw == null || clampedExternalRaw.isEmpty)
            ? null
            : clampedExternalRaw;
    final clampedCategoryRaw = resolvedCategoryName == null
        ? null
        : FireflyTextUtils.clampCategoryName(resolvedCategoryName);
    final finalCategoryName =
        (clampedCategoryRaw == null || clampedCategoryRaw.isEmpty)
            ? null
            : clampedCategoryRaw;

    parsedRows.add(
      _ParsedCsvRow(
        rowNumber: rowNumber,
        date: dt,
        dateMinuteKey: _formatMinuteKey(dt),
        type: txType,
        amountMinor: amountMinor,
        externalId: finalExternalId,
        currencyCode: rowCurrencyCode,
        currencySymbol: rowSymbol,
        currencyDecimalPlaces: rowDecimals,
        sourceName: FireflyTextUtils.clampShortName(sourceName),
        destinationName: FireflyTextUtils.clampShortName(destinationName),
        categoryName: finalCategoryName,
        description: description,
        notes: finalNotes,
        tags: FireflyTextUtils.clampTags(rowTags),
      ),
    );
  }

  parsedRows.sort((a, b) {
    final cmp = a.date.compareTo(b.date);
    return cmp != 0 ? cmp : a.rowNumber.compareTo(b.rowNumber);
  });

  return (
    totalDataRows: totalDataRows,
    skippedCount: skippedCount,
    parsedRows: parsedRows,
    plannedRows: plannedRows,
    warnings: warnings,
  );
}

Map<String, String> _lowerKeyMap(Map<String, String> input) => <String, String>{
      for (final entry in input.entries)
        entry.key.trim().toLowerCase(): entry.value.trim(),
    };

bool _matchesCsvRule(
  CsvImportRuleCondition when, {
  required String localDay,
  required String type,
  required String category,
  required int amountMinor,
  required int decimals,
  required String notes,
}) {
  if (when.date != null && when.date != localDay) return false;
  if (when.type != null && when.type != type) return false;

  final catLower = category.trim().toLowerCase();
  if (when.category != null &&
      when.category!.trim().toLowerCase() != catLower) {
    return false;
  }
  if (when.categoryIn.isNotEmpty &&
      !when.categoryIn.any((c) => c.trim().toLowerCase() == catLower)) {
    return false;
  }

  if (when.amount != null) {
    final targetMinor =
        MoneyUtils.parseToMinor(when.amount, decimalPlaces: decimals)?.abs();
    if (targetMinor != amountMinor) return false;
  }
  if (when.amountIn.isNotEmpty) {
    final matchesAnyAmount = when.amountIn.any((a) {
      final targetMinor =
          MoneyUtils.parseToMinor(a, decimalPlaces: decimals)?.abs();
      return targetMinor == amountMinor;
    });
    if (!matchesAnyAmount) return false;
  }

  final notesLower = notes.trim().toLowerCase();
  if (when.notesEquals != null &&
      when.notesEquals!.trim().toLowerCase() != notesLower) {
    return false;
  }
  if (when.notesContainsAny.isNotEmpty &&
      !when.notesContainsAny
          .any((needle) => notesLower.contains(needle.trim().toLowerCase()))) {
    return false;
  }

  return true;
}

CsvImportPlannedRow _skippedCsvRow({
  required int rowNumber,
  required DateTime date,
  required String type,
  required int amountMinor,
  String? currencyCode,
  required String currencySymbol,
  required int currencyDecimalPlaces,
  String sourceName = '',
  String destinationName = '',
  String? categoryName,
  required String description,
  String? notes,
  required String warning,
}) {
  return CsvImportPlannedRow(
    rowNumber: rowNumber,
    action: CsvImportAction.skipped,
    date: date,
    dateMinuteKey: _formatMinuteKey(date),
    type: type,
    amountMinor: amountMinor,
    currencyCode: currencyCode,
    currencySymbol: currencySymbol,
    currencyDecimalPlaces: currencyDecimalPlaces,
    sourceName: sourceName,
    destinationName: destinationName,
    categoryName: categoryName,
    description: description,
    notes: notes,
    warning: warning,
  );
}
