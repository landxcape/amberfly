part of 'csv_importer.dart';

class CsvImportPlannedRow {
  const CsvImportPlannedRow({
    required this.rowNumber,
    required this.action,
    required this.date,
    required this.dateMinuteKey,
    required this.type,
    required this.amountMinor,
    required this.sourceName,
    required this.destinationName,
    required this.description,
    this.externalId,
    this.currencyCode,
    required this.currencySymbol,
    required this.currencyDecimalPlaces,
    this.sourceId,
    this.sourceType,
    this.destinationId,
    this.destinationType,
    this.categoryId,
    this.categoryName,
    this.notes,
    this.tags = const <String>[],
    this.matchedExisting,
    this.warning,
  });

  final int rowNumber;
  final CsvImportAction action;
  final DateTime date;
  final String dateMinuteKey;
  final String type;
  final int amountMinor;
  final String? externalId;
  final String? currencyCode;
  final String currencySymbol;
  final int currencyDecimalPlaces;
  final String? sourceId;
  final String sourceName;
  final String? sourceType;
  final String? destinationId;
  final String destinationName;
  final String? destinationType;
  final String? categoryId;
  final String? categoryName;
  final String description;
  final String? notes;
  final List<String> tags;
  final Transaction? matchedExisting;
  final String? warning;
}

class CsvImportPlan {
  const CsvImportPlan({
    required this.totalRows,
    required this.newCount,
    required this.updateCount,
    required this.unchangedCount,
    required this.skippedCount,
    required this.rows,
    required this.warnings,
    required this.currencyCode,
    required this.currencySymbol,
    required this.currencyDecimalPlaces,
    required this.cachedTransactionCount,
  });

  final int totalRows;
  final int newCount;
  final int updateCount;
  final int unchangedCount;
  final int skippedCount;
  final List<CsvImportPlannedRow> rows;
  final List<String> warnings;
  final String currencyCode;
  final String currencySymbol;
  final int currencyDecimalPlaces;
  final int cachedTransactionCount;

  CsvImportPreviewEntity toPreviewEntity() {
    final actionable = rows
        .where(
          (row) =>
              row.action == CsvImportAction.skipped ||
              row.action == CsvImportAction.update ||
              row.action == CsvImportAction.insert,
        )
        .toList()
      ..sort((a, b) {
        final cmp = b.date.compareTo(a.date);
        return cmp != 0 ? cmp : b.rowNumber.compareTo(a.rowNumber);
      });

    final samples = actionable
        .map(
          (row) => CsvImportRowPreview(
            rowNumber: row.rowNumber,
            action: row.action,
            date: row.date,
            type: row.type,
            amountMinor: row.amountMinor,
            currencyCode: row.currencyCode ?? currencyCode,
            currencySymbol: row.currencySymbol,
            currencyDecimalPlaces: row.currencyDecimalPlaces,
            description: row.description,
            sourceName: row.sourceName,
            destinationName: row.destinationName,
            categoryName: row.categoryName,
            notes: row.notes,
            warning: row.warning,
            changes: row.action == CsvImportAction.update
                ? _buildUpdateChanges(
                    row,
                    currencyCode: row.currencyCode ?? currencyCode,
                    currencySymbol: row.currencySymbol,
                    decimalPlaces: row.currencyDecimalPlaces,
                  )
                : const <String>[],
          ),
        )
        .toList();

    return CsvImportPreviewEntity(
      totalRows: totalRows,
      newCount: newCount,
      updateCount: updateCount,
      unchangedCount: unchangedCount,
      skippedCount: skippedCount,
      sampleRows: samples,
      warnings: warnings,
      cachedTransactionCount: cachedTransactionCount,
    );
  }

  static List<String> _buildUpdateChanges(
    CsvImportPlannedRow row, {
    required String currencyCode,
    required String currencySymbol,
    required int decimalPlaces,
  }) {
    final existing = row.matchedExisting;
    if (existing == null) return const <String>[];

    final diffs = <String>[];
    if (existing.type != row.type) {
      diffs.add('Type: ${existing.type} → ${row.type}');
    }
    if (existing.amountMinor.abs() != row.amountMinor.abs()) {
      final oldAmt = MoneyUtils.format(
        existing.amountMinor.abs(),
        currencyCode: existing.currencyCode,
        currencySymbol: existing.currencySymbol,
        decimalPlaces: existing.currencyDecimalPlaces,
      );
      final newAmt = MoneyUtils.format(
        row.amountMinor.abs(),
        currencyCode: currencyCode,
        currencySymbol: currencySymbol,
        decimalPlaces: decimalPlaces,
      );
      diffs.add('Amount: $oldAmt → $newAmt');
    }
    final oldSrc = (existing.sourceName ?? '').trim();
    if (oldSrc != row.sourceName.trim()) {
      diffs.add('From: $oldSrc → ${row.sourceName.trim()}');
    }
    final oldDst = (existing.destinationName ?? '').trim();
    if (oldDst != row.destinationName.trim()) {
      diffs.add('To: $oldDst → ${row.destinationName.trim()}');
    }
    final oldCat = (existing.categoryName ?? '').trim();
    final newCat = (row.categoryName ?? '').trim();
    if (oldCat != newCat) {
      diffs.add(
        'Category: ${oldCat.isEmpty ? 'None' : oldCat} → ${newCat.isEmpty ? 'None' : newCat}',
      );
    }
    final oldDesc =
        FireflyTextUtils.normalizeDescriptionForCompare(existing.description);
    final newDesc =
        FireflyTextUtils.normalizeDescriptionForCompare(row.description);
    if (oldDesc != newDesc) {
      diffs.add('Desc: "$oldDesc" → "$newDesc"');
    }
    final oldNotes = (existing.notes ?? '').trim();
    final newNotes = (row.notes ?? '').trim();
    if (oldNotes != newNotes) {
      diffs.add(
        'Notes: ${oldNotes.isEmpty ? 'None' : '"$oldNotes"'} → ${newNotes.isEmpty ? 'None' : '"$newNotes"'}',
      );
    }
    return diffs;
  }
}

class _ParsedCsvRow {
  const _ParsedCsvRow({
    required this.rowNumber,
    required this.date,
    required this.dateMinuteKey,
    required this.type,
    required this.amountMinor,
    required this.sourceName,
    required this.destinationName,
    required this.description,
    this.externalId,
    this.currencyCode,
    required this.currencySymbol,
    required this.currencyDecimalPlaces,
    this.categoryName,
    this.notes,
    this.tags = const <String>[],
  });

  final int rowNumber;
  final DateTime date;
  final String dateMinuteKey;
  final String type;
  final int amountMinor;
  final String? externalId;
  final String? currencyCode;
  final String currencySymbol;
  final int currencyDecimalPlaces;
  final String sourceName;
  final String destinationName;
  final String? categoryName;
  final String description;
  final String? notes;
  final List<String> tags;
}

class _ParsedDateResult {
  const _ParsedDateResult({
    required this.utc,
    required this.localDay,
  });

  final DateTime utc;
  final String localDay;
}
