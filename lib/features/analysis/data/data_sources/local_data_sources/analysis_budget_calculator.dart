import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/data/data_sources/local_data_sources/analysis_series_calculator.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';

int? _budgetLimitPrimaryAmountMinor(BudgetLimit limit, String primaryCode) {
  if (limit.currencyCode == primaryCode) {
    return limit.amountMinor.abs();
  }
  if (limit.primaryCurrencyCode == primaryCode && limit.pcAmountMinor != null) {
    return limit.pcAmountMinor!.abs();
  }
  return null;
}

bool _limitOverlapsRange(BudgetLimit limit, PeriodRange range) {
  final limitStartUtc = limit.start.toUtc();
  final limitEndUtc = limit.end.toUtc();
  final limitStartDay = DateTime.utc(limitStartUtc.year, limitStartUtc.month, limitStartUtc.day);
  final limitEndDay = DateTime.utc(limitEndUtc.year, limitEndUtc.month, limitEndUtc.day);
  if (range.start != null) {
    final rStart = range.start!;
    final rangeStartDay = DateTime.utc(rStart.year, rStart.month, rStart.day);
    if (limitEndDay.isBefore(rangeStartDay)) return false;
  }
  if (range.endExclusive != null) {
    final rEnd = range.endExclusive!;
    final rangeEndDay = DateTime.utc(rEnd.year, rEnd.month, rEnd.day);
    if (!limitStartDay.isBefore(rangeEndDay)) return false;
  }
  return true;
}

({
  List<BudgetProgressItem> items,
  int unbudgetedMinor,
  int unbudgetedCount,
  bool hasAnyBudgets,
}) buildAnalysisBudgetProgress({
  required PeriodRange range,
  required List<AnalysisResolvedTx> expenses,
  required List<Budget> budgets,
  required List<BudgetLimit> budgetLimits,
  required String primaryCode,
  required DateTime now,
}) {
  final hasAnyBudgets = budgets.isNotEmpty || budgetLimits.isNotEmpty;
  final budgetById = <String, Budget>{
    for (final b in budgets) b.id: b,
  };

  var unbudgetedMinor = 0;
  var unbudgetedCount = 0;
  final spentByBudget = <String, int>{};
  final countByBudget = <String, int>{};
  final fallbackNameByBudget = <String, String>{};

  for (final item in expenses) {
    final rawId = (item.tx.budgetId ?? '').trim();
    if (rawId.isEmpty) {
      // Wait until local drafts sync so server-side Firefly rules can assign a budget first.
      if (item.tx.syncState == SyncStates.synced) {
        unbudgetedMinor += item.amountMinor;
        unbudgetedCount += 1;
      }
      continue;
    }
    spentByBudget[rawId] = (spentByBudget[rawId] ?? 0) + item.amountMinor;
    countByBudget[rawId] = (countByBudget[rawId] ?? 0) + 1;
    final rawName = (item.tx.budgetName ?? '').trim();
    if (rawName.isNotEmpty && !fallbackNameByBudget.containsKey(rawId)) {
      fallbackNameByBudget[rawId] = rawName;
    }
  }

  final limitByBudget = <String, int>{};
  for (final limit in budgetLimits) {
    if (!_limitOverlapsRange(limit, range)) continue;
    final amount = _budgetLimitPrimaryAmountMinor(limit, primaryCode);
    if (amount == null) continue;
    limitByBudget[limit.budgetId] = (limitByBudget[limit.budgetId] ?? 0) + amount;
  }

  final start = range.start;
  final endExclusive = range.endExclusive;
  var isActivePeriod = false;
  var totalDays = 0;
  var elapsedDays = 0;
  var daysRemaining = 0;
  double? elapsedRatio;

  if (start != null && endExclusive != null) {
    final startDay = analysisDateOnly(start);
    final endDay = analysisDateOnly(endExclusive);
    totalDays = endDay.difference(startDay).inDays;
    final today = analysisDateOnly(now);
    if (totalDays > 0 && !today.isBefore(startDay) && today.isBefore(endDay)) {
      isActivePeriod = true;
      elapsedDays = (today.difference(startDay).inDays + 1).clamp(1, totalDays);
      daysRemaining = totalDays - elapsedDays;
      elapsedRatio = (elapsedDays / totalDays).clamp(0.0, 1.0);
    }
  }

  final candidateIds = <String>{...limitByBudget.keys, ...spentByBudget.keys};
  final items = <BudgetProgressItem>[];

  for (final id in candidateIds) {
    final budget = budgetById[id];
    if (budget != null && !budget.active) continue;

    final limitMinor = limitByBudget[id];
    final spentMinor = spentByBudget[id] ?? 0;
    if (limitMinor == null && spentMinor <= 0) continue;

    final name = budget?.name.trim().isNotEmpty == true
        ? budget!.name.trim()
        : (fallbackNameByBudget[id] ?? id);
    final txCount = countByBudget[id] ?? 0;
    final isOver = limitMinor != null && spentMinor > limitMinor;
    final remaining = limitMinor != null ? limitMinor - spentMinor : null;
    final remainingPerDayMinor =
        (isActivePeriod && remaining != null && remaining > 0 && daysRemaining > 0)
            ? remaining ~/ daysRemaining
            : null;
    // Suppress linear projection on early/lumpy fixed-bill budgets (e.g. rent, EMI).
    final projectedMinor =
        (isActivePeriod && elapsedDays >= 5 && txCount >= 3 && spentMinor > 0)
            ? (spentMinor * totalDays) ~/ elapsedDays
            : null;
    final isAtRisk =
        !isOver && projectedMinor != null && limitMinor != null && projectedMinor > limitMinor;

    items.add(
      BudgetProgressItem(
        budgetId: id,
        name: name,
        limitMinor: limitMinor,
        spentMinor: spentMinor,
        transactionCount: txCount,
        elapsedRatio: elapsedRatio,
        remainingPerDayMinor: remainingPerDayMinor,
        projectedMinor: projectedMinor,
        isOver: isOver,
        isAtRisk: isAtRisk,
      ),
    );
  }

  items.sort((a, b) {
    final overCmp = (b.isOver ? 1 : 0).compareTo(a.isOver ? 1 : 0);
    if (overCmp != 0) return overCmp;
    final riskCmp = (b.isAtRisk ? 1 : 0).compareTo(a.isAtRisk ? 1 : 0);
    if (riskCmp != 0) return riskCmp;
    final aHasLimit = a.limitMinor != null && a.limitMinor! > 0;
    final bHasLimit = b.limitMinor != null && b.limitMinor! > 0;
    if (aHasLimit && bHasLimit) {
      final pctCmp = (b.spentMinor / b.limitMinor!).compareTo(a.spentMinor / a.limitMinor!);
      if (pctCmp != 0) return pctCmp;
    } else if (aHasLimit != bHasLimit) {
      return aHasLimit ? -1 : 1;
    }
    final spentCmp = b.spentMinor.compareTo(a.spentMinor);
    if (spentCmp != 0) return spentCmp;
    return a.name.toLowerCase().compareTo(b.name.toLowerCase());
  });

  return (
    items: items,
    unbudgetedMinor: unbudgetedMinor,
    unbudgetedCount: unbudgetedCount,
    hasAnyBudgets: hasAnyBudgets,
  );
}
