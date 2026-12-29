enum CsvImportAction {
  insert,
  update,
  unchanged,
  skipped,
}

class CsvImportRowPreview {
  const CsvImportRowPreview({
    required this.rowNumber,
    required this.action,
    required this.date,
    required this.type,
    required this.amountMinor,
    required this.currencyCode,
    required this.currencySymbol,
    required this.currencyDecimalPlaces,
    required this.description,
    required this.sourceName,
    required this.destinationName,
    this.categoryName,
    this.notes,
    this.warning,
    this.changes = const <String>[],
  });

  final int rowNumber;
  final CsvImportAction action;
  final DateTime date;
  final String type;
  final int amountMinor;
  final String currencyCode;
  final String currencySymbol;
  final int currencyDecimalPlaces;
  final String description;
  final String sourceName;
  final String destinationName;
  final String? categoryName;
  final String? notes;
  final String? warning;
  final List<String> changes;
}

class CsvImportPreviewEntity {
  const CsvImportPreviewEntity({
    required this.totalRows,
    required this.newCount,
    required this.updateCount,
    required this.unchangedCount,
    required this.skippedCount,
    required this.sampleRows,
    required this.warnings,
    required this.cachedTransactionCount,
  });

  final int totalRows;
  final int newCount;
  final int updateCount;
  final int unchangedCount;
  final int skippedCount;
  final List<CsvImportRowPreview> sampleRows;
  final List<String> warnings;
  final int cachedTransactionCount;

  int get actionableCount => newCount + updateCount;
}

class CsvImportResultEntity {
  const CsvImportResultEntity({
    required this.insertedCount,
    required this.updatedCount,
    required this.unchangedCount,
    required this.skippedCount,
  });

  final int insertedCount;
  final int updatedCount;
  final int unchangedCount;
  final int skippedCount;

  int get appliedCount => insertedCount + updatedCount;
}
