import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_entity.freezed.dart';

@freezed
abstract class AccountEntity with _$AccountEntity {
  const factory AccountEntity({
    required String id,
    required String name,
    required String type,
    String? accountRole,
    @Default(true) bool active,
    @Default(true) bool includeNetWorth,
    @Default(true) bool objectHasCurrencySetting,
    String? currencyId,
    required String currencyCode,
    @Default('') String currencyName,
    required String currencySymbol,
    @Default(2) int currencyDecimalPlaces,
    String? primaryCurrencyCode,
    String? primaryCurrencySymbol,
    int? primaryCurrencyDecimalPlaces,
    @Default(0) int currentBalanceMinor,
    int? pcCurrentBalanceMinor,
    @Default(0) int pendingDeltaMinor,
    @Default(0) int liveBalanceMinor,
    String? creditCardType,
    String? liabilityType,
    String? notes,
    String? lastActivity,
  }) = _AccountEntity;
}

/// Read-only view model for a cached Firefly III piggy bank.
class PiggyBankSummaryItem {
  const PiggyBankSummaryItem({
    required this.id,
    required this.name,
    this.accountName,
    required this.currencyCode,
    required this.currencySymbol,
    this.currencyDecimalPlaces = 2,
    required this.currentAmountMinor,
    required this.targetAmountMinor,
    this.percentage,
    this.active = true,
  });

  final String id;
  final String name;
  final String? accountName;
  final String currencyCode;
  final String currencySymbol;
  final int currencyDecimalPlaces;
  final int currentAmountMinor;
  final int targetAmountMinor;
  final int? percentage;
  final bool active;

  double get progressFraction {
    final pct = percentage;
    if (pct != null) {
      return (pct / 100).clamp(0.0, 1.0);
    }
    if (targetAmountMinor <= 0) return 0.0;
    return (currentAmountMinor / targetAmountMinor).clamp(0.0, 1.0);
  }

  int get displayPercent => (progressFraction * 100).round();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PiggyBankSummaryItem &&
          id == other.id &&
          name == other.name &&
          accountName == other.accountName &&
          currencyCode == other.currencyCode &&
          currencySymbol == other.currencySymbol &&
          currencyDecimalPlaces == other.currencyDecimalPlaces &&
          currentAmountMinor == other.currentAmountMinor &&
          targetAmountMinor == other.targetAmountMinor &&
          percentage == other.percentage &&
          active == other.active;

  @override
  int get hashCode => Object.hash(
        id,
        name,
        accountName,
        currencyCode,
        currencySymbol,
        currencyDecimalPlaces,
        currentAmountMinor,
        targetAmountMinor,
        percentage,
        active,
      );
}

@freezed
abstract class AccountsSummaryEntity with _$AccountsSummaryEntity {
  const factory AccountsSummaryEntity({
    required int netWorthMinor,
    @Default(0) int allTimeExpenseMinor,
    @Default(0) int allTimeIncomeMinor,
    required String currencyCode,
    required String currencySymbol,
    @Default(2) int decimalPlaces,
    @Default(<AccountEntity>[]) List<AccountEntity> accounts,
    DateTime? nextLoanDueDate,
    @Default(<PiggyBankSummaryItem>[]) List<PiggyBankSummaryItem> piggyBanks,
  }) = _AccountsSummaryEntity;
}
