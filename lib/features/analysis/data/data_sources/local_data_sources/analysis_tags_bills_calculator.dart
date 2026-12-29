import 'dart:convert';

import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/data/data_sources/local_data_sources/analysis_series_calculator.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';

/// Aggregates primary-currency expense totals per Firefly III tag.
List<TagBreakdownItem> buildAnalysisTagBreakdown({
  required List<AnalysisResolvedTx> expenses,
  required int totalExpenseMinor,
}) {
  final byTag = <String, ({int amount, int count})>{};
  for (final item in expenses) {
    final raw = item.tx.tagsJson;
    if (raw == null || raw.trim().isEmpty) continue;
    List<String> tags;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) continue;
      tags = decoded.map((e) => e.toString().trim()).where((e) => e.isNotEmpty).toSet().toList();
    } on FormatException {
      continue;
    }
    for (final tag in tags) {
      final prev = byTag[tag];
      byTag[tag] = (
        amount: (prev?.amount ?? 0) + item.amountMinor,
        count: (prev?.count ?? 0) + 1,
      );
    }
  }

  final items = byTag.entries.map((entry) {
    final share = totalExpenseMinor > 0 ? entry.value.amount / totalExpenseMinor : 0.0;
    return TagBreakdownItem(
      tag: entry.key,
      amountMinor: entry.value.amount,
      share: share.clamp(0.0, 1.0),
      transactionCount: entry.value.count,
    );
  }).toList()
    ..sort((a, b) => b.amountMinor.compareTo(a.amountMinor));

  return items;
}

/// Evaluates observational Firefly III bills against the selected [range].
List<BillStatusItem> buildAnalysisBills({
  required PeriodRange range,
  required List<Bill> bills,
  required DateTime now,
}) {
  if (bills.isEmpty) return const <BillStatusItem>[];
  final today = analysisDateOnly(now);
  final start = range.start != null ? analysisDateOnly(range.start!) : null;
  final endExclusive = range.endExclusive != null ? analysisDateOnly(range.endExclusive!) : null;

  bool inRange(DateTime dt) {
    final d = analysisDateOnly(dt);
    if (start != null && d.isBefore(start)) return false;
    if (endExclusive != null && !d.isBefore(endExclusive)) return false;
    return true;
  }

  final active = bills.where((b) => b.active).toList()
    ..sort((a, b) {
      final cmp = a.order.compareTo(b.order);
      return cmp != 0 ? cmp : a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });

  final out = <BillStatusItem>[];
  for (final bill in active) {
    final paidDates = _decodeIsoDates(bill.paidDatesJson);
    final payDates = _decodeIsoDates(bill.payDatesJson);

    DateTime? paidInRange;
    for (final d in paidDates) {
      if (inRange(d) && (paidInRange == null || d.isAfter(paidInRange))) {
        paidInRange = d;
      }
    }

    DateTime? dueInRange;
    for (final d in payDates) {
      if (inRange(d) && (dueInRange == null || d.isBefore(dueInRange))) {
        dueInRange = d;
      }
    }

    final BillPeriodStatus status;
    if (paidInRange != null) {
      status = BillPeriodStatus.paid;
    } else if (dueInRange != null && analysisDateOnly(dueInRange).isBefore(today)) {
      status = BillPeriodStatus.missed;
    } else if (endExclusive != null && !today.isBefore(endExclusive)) {
      status = BillPeriodStatus.missed;
    } else {
      status = BillPeriodStatus.upcoming;
    }

    final avgMinor = bill.amountAvgMinor > 0
        ? bill.amountAvgMinor
        : (bill.amountMinMinor + bill.amountMaxMinor) ~/ 2;

    out.add(
      BillStatusItem(
        id: bill.id,
        name: bill.name,
        expectedMinMinor: bill.amountMinMinor,
        expectedMaxMinor: bill.amountMaxMinor,
        expectedAvgMinor: avgMinor,
        repeatFreq: bill.repeatFreq,
        status: status,
        paidDate: paidInRange,
        nextExpectedMatch: bill.nextExpectedMatch ?? dueInRange,
      ),
    );
  }
  return out;
}

List<DateTime> _decodeIsoDates(String? raw) {
  if (raw == null || raw.trim().isEmpty) return const <DateTime>[];
  try {
    final decoded = jsonDecode(raw);
    if (decoded is! List) return const <DateTime>[];
    return decoded
        .map((e) => DateTime.tryParse(e.toString()))
        .whereType<DateTime>()
        .toList();
  } on FormatException {
    return const <DateTime>[];
  }
}
