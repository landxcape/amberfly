import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_config.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_entity.dart';
import 'package:csv/csv.dart';

part 'csv_importer_date_parser.dart';
part 'csv_importer_models.dart';
part 'csv_importer_row_parser.dart';

/// Pure parser & deduplicating diff engine for configurable CSV imports.
class CsvImporter {
  const CsvImporter._();

  /// Parses ISO-8601 timestamps or configured local date formats.
  static DateTime? parseDate(String raw, {String dateFormat = 'iso'}) {
    return _parseCsvDateWithLocalDay(raw, dateFormat: dateFormat)?.utc;
  }

  /// Formats an instant as a UTC minute bucket (`YYYY-MM-DDTHH:MM`).
  static String toMinuteKey(DateTime instant) => _formatMinuteKey(instant);

  /// Parses CSV text using [config] and builds an O(n) deduplicated import plan.
  static CsvImportPlan parseAndPlan({
    required String rawCsv,
    required List<Account> accounts,
    required List<Category> categories,
    required List<Transaction> existingTransactions,
    required String currencyCode,
    required String currencySymbol,
    required int currencyDecimalPlaces,
    CsvImportConfig? config,
    Map<String, int> currencyDecimalsByCode = const <String, int>{},
    Map<String, String> currencySymbolsByCode = const <String, String>{},
  }) {
    final activeConfig = config ?? CsvImportConfig.standardFirefly();
    final parsed = _parseCsvRows(
      rawCsv: rawCsv,
      activeConfig: activeConfig,
      currencyCode: currencyCode,
      currencySymbol: currencySymbol,
      currencyDecimalPlaces: currencyDecimalPlaces,
      currencyDecimalsByCode: currencyDecimalsByCode,
      currencySymbolsByCode: currencySymbolsByCode,
    );

    final warnings = parsed.warnings;
    final plannedRows = parsed.plannedRows;
    var skippedCount = parsed.skippedCount;

    final balanceAccountsByExact = <String, Account>{};
    final balanceAccountsByLower = <String, Account>{};
    final counterpartyByExact = <String, Account>{};
    final counterpartyByLower = <String, Account>{};
    for (final acc in accounts) {
      final name = acc.name.trim();
      final lower = name.toLowerCase();
      if (FireflyAccountTypes.isAssetOrLiability(acc.type)) {
        balanceAccountsByExact.putIfAbsent(name, () => acc);
        balanceAccountsByLower.putIfAbsent(lower, () => acc);
      } else if (acc.type == FireflyAccountTypes.expense ||
          acc.type == FireflyAccountTypes.revenue) {
        counterpartyByExact.putIfAbsent('${acc.type}|$name', () => acc);
        counterpartyByLower.putIfAbsent('${acc.type}|$lower', () => acc);
      }
    }

    Account? findBalanceAccount(String name) {
      final trimmed = name.trim();
      if (trimmed.isEmpty) return null;
      return balanceAccountsByExact[trimmed] ??
          balanceAccountsByLower[trimmed.toLowerCase()];
    }

    // Never fall back to balance accounts; Firefly resolves/creates counterparties by name.
    Account? findAnyAccount(String name, {required String expectedType}) {
      final trimmed = name.trim();
      if (trimmed.isEmpty) return null;
      return counterpartyByExact['$expectedType|$trimmed'] ??
          counterpartyByLower['$expectedType|${trimmed.toLowerCase()}'];
    }

    final categoriesByLower = <String, Category>{
      for (final c in categories) c.name.trim().toLowerCase(): c,
    };

    final externalIdIndex = <String, Transaction>{};
    final exactIndex = <String, List<Transaction>>{};
    final timeAccountIndex = <String, List<Transaction>>{};
    final eligibleExisting = existingTransactions.where(
      (tx) =>
          !tx.isDeleted &&
          (TransactionTypes.userEditable.contains(tx.type) ||
              tx.type == TransactionTypes.reconciliation),
    );

    for (final tx in eligibleExisting) {
      final extId = tx.externalId?.trim();
      if (extId != null && extId.isNotEmpty) {
        externalIdIndex.putIfAbsent(extId, () => tx);
      }

      final minuteKey = toMinuteKey(tx.date);
      final src = (tx.sourceName ?? '').trim();
      final dst = (tx.destinationName ?? '').trim();

      final exactKey = _exactKey(minuteKey, tx.type, src, dst);
      (exactIndex[exactKey] ??= <Transaction>[]).add(tx);

      if (findBalanceAccount(src) != null) {
        final key = _timeAccountKey(minuteKey, src.toLowerCase());
        (timeAccountIndex[key] ??= <Transaction>[]).add(tx);
      }
      if (findBalanceAccount(dst) != null) {
        final key = _timeAccountKey(minuteKey, dst.toLowerCase());
        (timeAccountIndex[key] ??= <Transaction>[]).add(tx);
      }
    }

    final claimedIds = <String>{};
    var newCount = 0;
    var updateCount = 0;
    var unchangedCount = 0;

    void addSkipped(_ParsedCsvRow row, String msg) {
      skippedCount++;
      warnings.add(msg);
      plannedRows.add(
        _skippedCsvRow(
          rowNumber: row.rowNumber,
          date: row.date,
          type: row.type,
          amountMinor: row.amountMinor,
          currencyCode: row.currencyCode,
          currencySymbol: row.currencySymbol,
          currencyDecimalPlaces: row.currencyDecimalPlaces,
          sourceName: row.sourceName,
          destinationName: row.destinationName,
          categoryName: row.categoryName,
          description: row.description,
          notes: row.notes,
          warning: msg,
        ),
      );
    }

    for (final row in parsed.parsedRows) {
      final srcAsset = row.type == TransactionTypes.deposit
          ? null
          : findBalanceAccount(row.sourceName);
      final dstAsset = row.type == TransactionTypes.withdrawal
          ? null
          : findBalanceAccount(row.destinationName);

      final missingAccounts = <String>[];
      if (row.type == TransactionTypes.deposit && dstAsset == null) {
        missingAccounts.add(row.destinationName);
      } else if (row.type == TransactionTypes.withdrawal && srcAsset == null) {
        missingAccounts.add(row.sourceName);
      } else if (row.type == TransactionTypes.transfer) {
        if (srcAsset == null) missingAccounts.add(row.sourceName);
        if (dstAsset == null) missingAccounts.add(row.destinationName);
      } else if (row.type == TransactionTypes.reconciliation) {
        if (srcAsset == null && dstAsset == null) {
          missingAccounts.add(
            row.sourceName.isNotEmpty ? row.sourceName : row.destinationName,
          );
        }
      }

      if (missingAccounts.isNotEmpty) {
        addSkipped(
          row,
          'Row ${row.rowNumber}: unknown account(s): ${missingAccounts.join(', ')}.',
        );
        continue;
      }

      if (row.type == TransactionTypes.transfer &&
          srcAsset != null &&
          dstAsset != null) {
        if (srcAsset.id == dstAsset.id) {
          addSkipped(
            row,
            'Row ${row.rowNumber}: transfer source and destination must be different accounts.',
          );
          continue;
        }
        if (!FireflyAccountTypes.canTransferBetween(
          srcAsset.type,
          dstAsset.type,
        )) {
          addSkipped(
            row,
            'Row ${row.rowNumber}: cannot transfer between ${srcAsset.type} and ${dstAsset.type} accounts.',
          );
          continue;
        }
      }

      final isReconciliation = row.type == TransactionTypes.reconciliation;
      if (isReconciliation) {
        if (srcAsset != null && dstAsset != null) {
          addSkipped(
            row,
            'Row ${row.rowNumber}: reconciliation requires one asset account and a reconciliation counterparty.',
          );
          continue;
        }
        final reconAccount = srcAsset ?? dstAsset!;
        if (reconAccount.type != FireflyAccountTypes.asset) {
          addSkipped(
            row,
            'Row ${row.rowNumber}: reconciliation requires an asset account, got "${reconAccount.name}" (${reconAccount.type}).',
          );
          continue;
        }
      }

      final resolvedSource = srcAsset ??
          (isReconciliation
              ? null
              : findAnyAccount(
                  row.sourceName,
                  expectedType: FireflyAccountTypes.revenue,
                ));
      final resolvedDest = dstAsset ??
          (isReconciliation
              ? null
              : findAnyAccount(
                  row.destinationName,
                  expectedType: FireflyAccountTypes.expense,
                ));

      final canonicalSrcName =
          resolvedSource?.name.trim() ?? row.sourceName.trim();
      final canonicalDstName =
          resolvedDest?.name.trim() ?? row.destinationName.trim();
      final resolvedCategory = row.categoryName != null
          ? categoriesByLower[row.categoryName!.trim().toLowerCase()]
          : null;

      final classification = _classifyRow(
        row: row,
        sourceName: canonicalSrcName,
        destinationName: canonicalDstName,
        touchedAssetNamesLower: <String>[
          if (srcAsset != null) srcAsset.name.trim().toLowerCase(),
          if (dstAsset != null) dstAsset.name.trim().toLowerCase(),
        ],
        externalIdIndex: externalIdIndex,
        exactIndex: exactIndex,
        timeAccountIndex: timeAccountIndex,
        claimedIds: claimedIds,
      );

      switch (classification.action) {
        case CsvImportAction.unchanged:
          unchangedCount++;
        case CsvImportAction.update:
          updateCount++;
        case CsvImportAction.insert:
          newCount++;
        case CsvImportAction.skipped:
          skippedCount++;
      }

      plannedRows.add(
        CsvImportPlannedRow(
          rowNumber: row.rowNumber,
          action: classification.action,
          date: row.date,
          dateMinuteKey: row.dateMinuteKey,
          type: row.type,
          amountMinor: row.amountMinor,
          externalId: row.externalId,
          currencyCode: row.currencyCode,
          currencySymbol: row.currencySymbol,
          currencyDecimalPlaces: row.currencyDecimalPlaces,
          sourceId: resolvedSource?.id,
          sourceName: canonicalSrcName,
          sourceType: resolvedSource?.type,
          destinationId: resolvedDest?.id,
          destinationName: canonicalDstName,
          destinationType: resolvedDest?.type,
          categoryId: resolvedCategory?.id,
          categoryName: resolvedCategory?.name ?? row.categoryName,
          description: row.description,
          notes: row.notes,
          tags: row.tags,
          matchedExisting: classification.matched,
        ),
      );
    }

    return CsvImportPlan(
      totalRows: parsed.totalDataRows,
      newCount: newCount,
      updateCount: updateCount,
      unchangedCount: unchangedCount,
      skippedCount: skippedCount,
      rows: plannedRows,
      warnings: warnings,
      currencyCode: currencyCode,
      currencySymbol: currencySymbol,
      currencyDecimalPlaces: currencyDecimalPlaces,
      cachedTransactionCount: eligibleExisting.length,
    );
  }

  static ({CsvImportAction action, Transaction? matched}) _classifyRow({
    required _ParsedCsvRow row,
    required String sourceName,
    required String destinationName,
    required List<String> touchedAssetNamesLower,
    required Map<String, Transaction> externalIdIndex,
    required Map<String, List<Transaction>> exactIndex,
    required Map<String, List<Transaction>> timeAccountIndex,
    required Set<String> claimedIds,
  }) {
    final csvDesc =
        FireflyTextUtils.normalizeDescriptionForCompare(row.description);
    final csvNotes = (row.notes ?? '').trim();
    final csvCat = (row.categoryName ?? '').trim();

    String claimKey(Transaction cand) {
      final jid = cand.transactionJournalId?.trim();
      return (jid != null && jid.isNotEmpty) ? jid : cand.localId;
    }

    bool matchesContent(Transaction cand) {
      return cand.type == row.type &&
          cand.amountMinor.abs() == row.amountMinor &&
          (cand.sourceName ?? '').trim().toLowerCase() ==
              sourceName.toLowerCase() &&
          (cand.destinationName ?? '').trim().toLowerCase() ==
              destinationName.toLowerCase() &&
          FireflyTextUtils.normalizeDescriptionForCompare(cand.description) ==
              csvDesc &&
          (cand.notes ?? '').trim() == csvNotes &&
          (cand.categoryName ?? '').trim() == csvCat;
    }

    // Tier 0: explicit external_id match.
    final extId = row.externalId;
    if (extId != null && extId.isNotEmpty) {
      final byExt = externalIdIndex[extId];
      if (byExt != null) {
        final key = claimKey(byExt);
        if (!claimedIds.contains(key)) {
          claimedIds.add(key);
          return (
            action: matchesContent(byExt)
                ? CsvImportAction.unchanged
                : CsvImportAction.update,
            matched: byExt,
          );
        }
      }
    }

    final exactCandidates = exactIndex[
            _exactKey(row.dateMinuteKey, row.type, sourceName, destinationName)] ??
        const <Transaction>[];

    // Tier 1: exact match among unclaimed candidates -> NOOP.
    for (final cand in exactCandidates) {
      final key = claimKey(cand);
      if (claimedIds.contains(key)) continue;
      if (cand.amountMinor.abs() == row.amountMinor &&
          FireflyTextUtils.normalizeDescriptionForCompare(cand.description) ==
              csvDesc &&
          (cand.notes ?? '').trim() == csvNotes &&
          (cand.categoryName ?? '').trim() == csvCat) {
        claimedIds.add(key);
        return (action: CsvImportAction.unchanged, matched: cand);
      }
    }

    // Tier 2: same (minute, type, src, dst) with modified fields -> UPDATE.
    for (final cand in exactCandidates) {
      final key = claimKey(cand);
      if (claimedIds.contains(key)) continue;
      claimedIds.add(key);
      return (action: CsvImportAction.update, matched: cand);
    }

    // Tier 3: type-change detection -> same minute, touched account, same amount, different type.
    for (final acctLower in touchedAssetNamesLower) {
      final timeCandidates =
          timeAccountIndex[_timeAccountKey(row.dateMinuteKey, acctLower)] ??
              const <Transaction>[];
      for (final cand in timeCandidates) {
        final key = claimKey(cand);
        if (claimedIds.contains(key)) continue;
        if (cand.type == row.type) continue;
        if (cand.amountMinor.abs() == row.amountMinor) {
          claimedIds.add(key);
          return (action: CsvImportAction.update, matched: cand);
        }
      }
    }

    return (action: CsvImportAction.insert, matched: null);
  }

  static String _exactKey(
    String minuteKey,
    String type,
    String src,
    String dst,
  ) {
    return '$minuteKey|$type|${src.trim().toLowerCase()}|${dst.trim().toLowerCase()}';
  }

  static String _timeAccountKey(String minuteKey, String acctLower) {
    return '$minuteKey|$acctLower';
  }
}
