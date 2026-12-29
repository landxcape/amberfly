import 'package:amberfly/core/utils/period_utils.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'analysis_entity.freezed.dart';

enum AnalysisViewMode {
  expenseOverview,
  incomeOverview,
  budgetOverview,
  tagOverview,
  expenseFlow,
  incomeFlow,
  accountAnalysis,
}

enum BillPeriodStatus { paid, upcoming, missed }

@freezed
abstract class TagBreakdownItem with _$TagBreakdownItem {
  const factory TagBreakdownItem({
    required String tag,
    required int amountMinor,
    required double share,
    required int transactionCount,
  }) = _TagBreakdownItem;
}

@freezed
abstract class BillStatusItem with _$BillStatusItem {
  const factory BillStatusItem({
    required String id,
    required String name,
    required int expectedMinMinor,
    required int expectedMaxMinor,
    required int expectedAvgMinor,
    required String repeatFreq,
    required BillPeriodStatus status,
    DateTime? paidDate,
    DateTime? nextExpectedMatch,
  }) = _BillStatusItem;
}

@freezed
abstract class BudgetProgressItem with _$BudgetProgressItem {
  const factory BudgetProgressItem({
    required String budgetId,
    required String name,
    int? limitMinor,
    required int spentMinor,
    required int transactionCount,
    double? elapsedRatio,
    int? remainingPerDayMinor,
    int? projectedMinor,
    required bool isOver,
    required bool isAtRisk,
  }) = _BudgetProgressItem;
}

@freezed
abstract class CategoryBreakdownItem with _$CategoryBreakdownItem {
  const factory CategoryBreakdownItem({
    required String id,
    required String name,
    required int amountMinor,
    @Default(0) int prevAmountMinor,
    required double share,
    required int shareBasisPoints,
    required int transactionCount,
  }) = _CategoryBreakdownItem;
}

@freezed
abstract class FlowBarItem with _$FlowBarItem {
  const factory FlowBarItem({
    required String label,
    required DateTime start,
    required int amountMinor,
    @Default(false) bool isCurrent,
  }) = _FlowBarItem;
}

@freezed
abstract class AccountFlowItem with _$AccountFlowItem {
  const factory AccountFlowItem({
    required String accountId,
    required String accountName,
    required String accountType,
    required int expenseMinor,
    required int incomeMinor,
  }) = _AccountFlowItem;
}

@freezed
abstract class ProjectedExpenseBreakdown with _$ProjectedExpenseBreakdown {
  const factory ProjectedExpenseBreakdown({
    required int totalProjectedMinor,
    required int spentSoFarMinor,
    required int fixedPaidMinor,
    required int fixedDueMinor,
    required int fixedDueCount,
    required int coreVariablePaidMinor,
    required int estimatedRemainingVariableMinor,
    required int outlierExcessMinor,
    required int coreDailyPaceMinor,
    required int priorCoreDailyMinor,
    required int blendedDailyPaceMinor,
    required int elapsedDays,
    required int remainingDays,
    required int baselineMonthsCount,
    required String baselineLabel,
    @Default(<String>[]) List<String> fixedDueNames,
  }) = _ProjectedExpenseBreakdown;
}

@freezed
abstract class AnalysisSnapshot with _$AnalysisSnapshot {
  const factory AnalysisSnapshot({
    required PeriodRange range,
    required int periodExpenseMinor,
    required int periodIncomeMinor,
    required int periodNetMinor,
    @Default(0) int prevExpenseMinor,
    @Default(0) int prevIncomeMinor,
    @Default(0) int prevNetMinor,
    int? projectedMonthEndExpenseMinor,
    ProjectedExpenseBreakdown? projection,
    int? coreDailySpendMinor,
    String? biggestExpenseDescription,
    int? biggestExpenseMinor,
    required String currencyCode,
    required String currencySymbol,
    @Default(2) int decimalPlaces,
    @Default(<CategoryBreakdownItem>[]) List<CategoryBreakdownItem> expenseCategories,
    @Default(<CategoryBreakdownItem>[]) List<CategoryBreakdownItem> incomeCategories,
    @Default(<FlowBarItem>[]) List<FlowBarItem> expenseFlow,
    @Default(<FlowBarItem>[]) List<FlowBarItem> incomeFlow,
    @Default(<AccountFlowItem>[]) List<AccountFlowItem> accountFlows,
    @Default(<int>[]) List<int> netWorthSparklineMinor,
    @Default(<BudgetProgressItem>[]) List<BudgetProgressItem> budgetProgress,
    @Default(<TagBreakdownItem>[]) List<TagBreakdownItem> tagBreakdown,
    @Default(<BillStatusItem>[]) List<BillStatusItem> bills,
    @Default(0) int unbudgetedExpenseMinor,
    @Default(0) int unbudgetedExpenseCount,
    @Default(false) bool hasAnyBudgets,
    double? savingsRatePercent,
    required int avgDailySpendMinor,
  }) = _AnalysisSnapshot;
}
