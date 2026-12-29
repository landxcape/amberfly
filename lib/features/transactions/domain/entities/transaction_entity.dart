import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_entity.freezed.dart';

@freezed
abstract class TransactionEntity with _$TransactionEntity {
  const factory TransactionEntity({
    required String localId,
    String? externalId,
    String? remoteId,
    String? transactionJournalId,
    required String type,
    required DateTime date,
    required int amountMinor,
    int? pcAmountMinor,
    int? foreignAmountMinor,
    String? currencyId,
    required String currencyCode,
    required String currencySymbol,
    @Default(2) int currencyDecimalPlaces,
    String? foreignCurrencyCode,
    String? foreignCurrencySymbol,
    int? foreignCurrencyDecimalPlaces,
    String? primaryCurrencyCode,
    String? primaryCurrencySymbol,
    int? primaryCurrencyDecimalPlaces,
    String? sourceId,
    String? sourceName,
    String? sourceType,
    String? destinationId,
    String? destinationName,
    String? destinationType,
    String? categoryId,
    String? categoryName,
    String? budgetId,
    String? budgetName,
    String? piggyBankId,
    String? piggyBankName,
    required String description,
    String? notes,
    @Default(<String>[]) List<String> tags,
    @Default(false) bool reconciled,
    @Default(false) bool isDeleted,
    @Default(1) int splitCount,
    required String syncState,
    String? lastError,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _TransactionEntity;
}

@freezed
abstract class TransactionCursor with _$TransactionCursor {
  const factory TransactionCursor({
    required DateTime date,
    required DateTime createdAt,
    required String localId,
  }) = _TransactionCursor;
}

@freezed
abstract class TransactionFilter with _$TransactionFilter {
  const factory TransactionFilter({
    String? query,
    DateTime? month,
    DateTime? startDate,
    DateTime? endDate,
    String? accountId,
    String? categoryId,
    String? budgetId,
    String? tag,
    String? type,
    @Default(false) bool unbudgetedOnly,
    @Default(false) bool pendingOnly,
    @Default(false) bool sortAscending,
    int? limit,
    TransactionCursor? cursor,
  }) = _TransactionFilter;

  const TransactionFilter._();

  bool get hasActiveFilters =>
      (query != null && query!.trim().isNotEmpty) ||
      month != null ||
      startDate != null ||
      endDate != null ||
      accountId != null ||
      categoryId != null ||
      (budgetId != null && budgetId!.isNotEmpty) ||
      (tag != null && tag!.isNotEmpty) ||
      unbudgetedOnly ||
      type != null ||
      pendingOnly;
}

@freezed
abstract class EditorAccountOption with _$EditorAccountOption {
  const factory EditorAccountOption({
    required String id,
    required String name,
    required String type,
    required String currencyCode,
    required String currencySymbol,
    @Default(2) int currencyDecimalPlaces,
    @Default(0) int currentBalanceMinor,
  }) = _EditorAccountOption;
}

@freezed
abstract class EditorCategoryOption with _$EditorCategoryOption {
  const factory EditorCategoryOption({
    required String id,
    required String name,
    String? iconKey,
    @Default(false) bool usedForExpense,
    @Default(false) bool usedForIncome,
    @Default(false) bool usedForTransfer,
  }) = _EditorCategoryOption;
}

@freezed
abstract class EditorPiggyBankOption with _$EditorPiggyBankOption {
  const factory EditorPiggyBankOption({
    required String id,
    required String name,
    @Default(0) int currentAmountMinor,
    int? targetAmountMinor,
    @Default('') String currencySymbol,
    @Default(2) int currencyDecimalPlaces,
  }) = _EditorPiggyBankOption;
}

@freezed
abstract class EditorCurrencyOption with _$EditorCurrencyOption {
  const factory EditorCurrencyOption({
    required String id,
    required String code,
    required String symbol,
    @Default(2) int decimalPlaces,
  }) = _EditorCurrencyOption;
}

@freezed
abstract class EditorDefaults with _$EditorDefaults {
  const factory EditorDefaults({
    required String lastType,
    String? lastSourceId,
    String? lastDestinationId,
    String? lastCategoryId,
    required String currencyCode,
    required String currencySymbol,
    @Default(2) int currencyDecimalPlaces,
    @Default(<EditorAccountOption>[]) List<EditorAccountOption> accounts,
    @Default(<EditorCategoryOption>[]) List<EditorCategoryOption> categories,
    @Default(<EditorCategoryOption>[]) List<EditorCategoryOption> mruCategories,
    @Default(<EditorPiggyBankOption>[]) List<EditorPiggyBankOption> piggyBanks,
    @Default(<EditorCurrencyOption>[]) List<EditorCurrencyOption> currencies,
    @Default(<String>[]) List<String> expenseCounterparties,
    @Default(<String>[]) List<String> revenueCounterparties,
  }) = _EditorDefaults;
}

@freezed
abstract class LedgerSummary with _$LedgerSummary {
  const factory LedgerSummary({
    @Default(0) int totalNetWorthMinor,
    @Default(0) int monthIncomeMinor,
    @Default(0) int monthExpenseMinor,
    required String currencyCode,
    required String currencySymbol,
    @Default(2) int decimalPlaces,
    DateTime? lastSyncedAt,
    @Default(0) int pendingCount,
    @Default(0) int failedCount,
  }) = _LedgerSummary;
}

@freezed
abstract class TransactionDraft with _$TransactionDraft {
  const factory TransactionDraft({
    required String type,
    required DateTime date,
    required int amountMinor,
    int? foreignAmountMinor,
    String? currencyId,
    required String currencyCode,
    required String currencySymbol,
    @Default(2) int currencyDecimalPlaces,
    String? foreignCurrencyCode,
    String? foreignCurrencySymbol,
    int? foreignCurrencyDecimalPlaces,
    String? sourceId,
    String? sourceName,
    String? sourceType,
    String? destinationId,
    String? destinationName,
    String? destinationType,
    String? categoryId,
    String? categoryName,
    String? budgetId,
    String? budgetName,
    String? piggyBankId,
    String? piggyBankName,
    required String description,
    String? notes,
    @Default(<String>[]) List<String> tags,
    @Default(false) bool reconciled,
  }) = _TransactionDraft;
}
