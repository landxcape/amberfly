import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/data/data_sources/local_data_sources/analysis_series_calculator.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:easy_localization/easy_localization.dart';

const int _projectionShrinkageTauDays = 8;
final RegExp _digitsRe = RegExp(r'\d+');
final RegExp _whitespaceRe = RegExp(r'\s+');
final DateFormat _fmtMonthShort = DateFormat('MMM');

String _normalizeKeyText(String raw) {
  return raw.toLowerCase().trim().replaceAll(_digitsRe, '#').replaceAll(_whitespaceRe, ' ');
}

String _txStreamKey(Transaction tx) {
  final cid = (tx.categoryId ?? '').trim();
  final dest = _normalizeKeyText(tx.destinationName ?? '');
  final desc = dest.isNotEmpty ? dest : _normalizeKeyText(tx.description);
  return '$cid|$desc';
}

String _txDisplayName(Transaction tx) {
  final dest = (tx.destinationName ?? '').trim();
  if (dest.isNotEmpty) return dest;
  final desc = tx.description.trim();
  if (desc.isNotEmpty) return desc;
  final cat = (tx.categoryName ?? '').trim();
  return cat.isNotEmpty ? cat : 'Recurring';
}

int _intMedian(List<int> values) {
  if (values.isEmpty) return 0;
  final sorted = List<int>.of(values)..sort();
  final mid = sorted.length ~/ 2;
  if (sorted.length.isOdd) return sorted[mid];
  return (sorted[mid - 1] + sorted[mid]) ~/ 2;
}

int _intMad(List<int> values, int median) {
  if (values.isEmpty) return 0;
  final diffs = <int>[for (final v in values) (v - median).abs()];
  return _intMedian(diffs);
}

/// Decomposed month-end projection: fixed bills (4-mo recurrence) +
/// one-off spike excess (counted once) + core variable spend shrunk toward
/// the trailing 3-month median (Empirical Bayes, tau = 8 days).
ProjectedExpenseBreakdown? computeDecomposedProjection({
  required PeriodRange range,
  required List<Transaction> transactions,
  required String primaryCode,
  required DateTime now,
}) {
  final start = range.start;
  final endExclusive = range.endExclusive;
  if (start == null || endExclusive == null) return null;

  final startDay = analysisDateOnly(start);
  final endDay = analysisDateOnly(endExclusive);
  final daysInMonth = endDay.difference(startDay).inDays;
  if (daysInMonth < 1) return null;

  final elapsedDays = now.day.clamp(1, daysInMonth);
  final remainingDays = daysInMonth - elapsedDays;

  // Build last 4 completed month buckets (index 0 = most recent).
  final hist4Ranges = List<PeriodRange>.generate(
    4,
    (i) => range.shift(-(i + 1)),
    growable: false,
  );
  final hist4Tx = List<List<AnalysisResolvedTx>>.generate(
    4,
    (_) => <AnalysisResolvedTx>[],
    growable: false,
  );
  final currentMonthTx = <AnalysisResolvedTx>[];
  final today = analysisDateOnly(now);

  for (final tx in transactions) {
    if (tx.type != TransactionTypes.withdrawal) continue;
    final amount = analysisPrimaryAmountMinor(tx, primaryCode);
    if (amount == null) continue;
    if (isInAnalysisRange(tx.date, range)) {
      if (!analysisDateOnly(tx.date).isAfter(today)) {
        currentMonthTx.add(AnalysisResolvedTx(tx: tx, amountMinor: amount));
      }
      continue;
    }
    for (var i = 0; i < 4; i++) {
      if (isInAnalysisRange(tx.date, hist4Ranges[i])) {
        hist4Tx[i].add(AnalysisResolvedTx(tx: tx, amountMinor: amount));
        break;
      }
    }
  }

  // Require at least 2 completed months among the most recent 3 with real activity.
  final hist3Indices = <int>[
    for (var i = 0; i < 3; i++)
      if (hist4Tx[i].length >= 5) i,
  ];
  if (hist3Indices.length < 2) return null;

  final hist4Indices = <int>[
    for (var i = 0; i < 4; i++)
      if (hist4Tx[i].length >= 5) i,
  ];

  // Detect fixed/recurring streams across trailing 4 completed months.
  final streamMonthlyTotals = <String, Map<int, List<int>>>{};
  final streamDisplayName = <String, String>{};
  for (final mIdx in hist4Indices) {
    for (final item in hist4Tx[mIdx]) {
      final key = _txStreamKey(item.tx);
      streamMonthlyTotals
          .putIfAbsent(key, () => <int, List<int>>{})
          .putIfAbsent(mIdx, () => <int>[])
          .add(item.amountMinor);
      streamDisplayName[key] = _txDisplayName(item.tx);
    }
  }

  final fixedAmounts = <String, int>{};
  for (final entry in streamMonthlyTotals.entries) {
    final monthMap = entry.value;
    if (monthMap.length < 2) continue;
    final counts = <int>[for (final v in monthMap.values) v.length];
    final maxCount = counts.reduce((a, b) => a > b ? a : b);
    if (maxCount > 2 || _intMedian(counts) > 1) continue;
    final totals = <int>[
      for (final v in monthMap.values) v.fold<int>(0, (s, x) => s + x),
    ];
    final med = _intMedian(totals);
    if (med <= 0) continue;
    if (_intMad(totals, med) * 4 <= med) {
      fixedAmounts[entry.key] = med;
    }
  }

  // Currency-agnostic one-off spike cap from trailing 3 completed months.
  final varAmounts = <int>[];
  final hist3Totals = <int>[];
  for (final mIdx in hist3Indices) {
    var mTotal = 0;
    for (final item in hist4Tx[mIdx]) {
      mTotal += item.amountMinor;
      if (!fixedAmounts.containsKey(_txStreamKey(item.tx))) {
        varAmounts.add(item.amountMinor);
      }
    }
    hist3Totals.add(mTotal);
  }
  final priorTotalMedian = _intMedian(hist3Totals);
  final varMed = _intMedian(varAmounts);
  final varMad = _intMad(varAmounts, varMed);
  final rawSpikeCap = varMed + 5 * (varMad > 1 ? varMad : 1);
  final floorCap = priorTotalMedian ~/ 20;
  final spikeCap = rawSpikeCap > floorCap ? rawSpikeCap : floorCap;

  // Historical monthly core variable baseline (last 3 completed months).
  final hist3CoreTotals = <int>[];
  for (final mIdx in hist3Indices) {
    var coreSum = 0;
    for (final item in hist4Tx[mIdx]) {
      if (fixedAmounts.containsKey(_txStreamKey(item.tx))) continue;
      coreSum += item.amountMinor > spikeCap ? spikeCap : item.amountMinor;
    }
    hist3CoreTotals.add(coreSum);
  }
  final priorCoreMonth = _intMedian(hist3CoreTotals);

  // Decompose current month withdrawals up to today.
  final paidFixedKeys = <String>{};
  var fixedPaidMinor = 0;
  var coreVariablePaidMinor = 0;
  var outlierExcessMinor = 0;
  for (final item in currentMonthTx) {
    final key = _txStreamKey(item.tx);
    if (fixedAmounts.containsKey(key)) {
      paidFixedKeys.add(key);
      fixedPaidMinor += item.amountMinor;
    } else if (spikeCap > 0 && item.amountMinor > spikeCap) {
      coreVariablePaidMinor += spikeCap;
      outlierExcessMinor += item.amountMinor - spikeCap;
    } else {
      coreVariablePaidMinor += item.amountMinor;
    }
  }

  final dueEntries = fixedAmounts.entries.where((e) => !paidFixedKeys.contains(e.key)).toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  var fixedDueMinor = 0;
  for (final e in dueEntries) {
    fixedDueMinor += e.value;
  }
  final fixedDueNames = dueEntries
      .take(5)
      .map((e) => streamDisplayName[e.key] ?? e.key)
      .toList(growable: false);

  final priorCoreDailyMinor = priorCoreMonth ~/ daysInMonth;
  final coreDailyPaceMinor = coreVariablePaidMinor ~/ elapsedDays;
  final blendedDailyPaceMinor =
      (elapsedDays * coreDailyPaceMinor + _projectionShrinkageTauDays * priorCoreDailyMinor) ~/
          (elapsedDays + _projectionShrinkageTauDays);
  final estimatedRemainingVariableMinor = remainingDays * blendedDailyPaceMinor;
  final spentSoFarMinor = fixedPaidMinor + coreVariablePaidMinor + outlierExcessMinor;
  final totalProjectedMinor = spentSoFarMinor + fixedDueMinor + estimatedRemainingVariableMinor;

  final oldestIdx = hist3Indices.last;
  final newestIdx = hist3Indices.first;
  final oldestStart = hist4Ranges[oldestIdx].start ?? hist4Ranges[oldestIdx].anchor;
  final newestStart = hist4Ranges[newestIdx].start ?? hist4Ranges[newestIdx].anchor;
  final baselineLabel = oldestIdx == newestIdx
      ? _fmtMonthShort.format(newestStart)
      : '${_fmtMonthShort.format(oldestStart)}–${_fmtMonthShort.format(newestStart)}';

  return ProjectedExpenseBreakdown(
    totalProjectedMinor: totalProjectedMinor,
    spentSoFarMinor: spentSoFarMinor,
    fixedPaidMinor: fixedPaidMinor,
    fixedDueMinor: fixedDueMinor,
    fixedDueCount: dueEntries.length,
    coreVariablePaidMinor: coreVariablePaidMinor,
    estimatedRemainingVariableMinor: estimatedRemainingVariableMinor,
    outlierExcessMinor: outlierExcessMinor,
    coreDailyPaceMinor: coreDailyPaceMinor,
    priorCoreDailyMinor: priorCoreDailyMinor,
    blendedDailyPaceMinor: blendedDailyPaceMinor,
    elapsedDays: elapsedDays,
    remainingDays: remainingDays,
    baselineMonthsCount: hist3Indices.length,
    baselineLabel: baselineLabel,
    fixedDueNames: fixedDueNames,
  );
}
