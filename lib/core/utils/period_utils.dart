import 'package:easy_localization/easy_localization.dart';

enum PeriodMode {
  daily,
  weekly,
  monthly,
  threeMonths,
  sixMonths,
  yearly,
  ytd,
  allTime,
}

class PeriodRange {
  const PeriodRange({
    required this.mode,
    required this.anchor,
    this.start,
    this.endExclusive,
  });

  final PeriodMode mode;
  final DateTime anchor;
  final DateTime? start;
  final DateTime? endExclusive;

  static PeriodRange forMode(PeriodMode mode, DateTime anchor) {
    final day = DateTime(anchor.year, anchor.month, anchor.day);
    return switch (mode) {
      PeriodMode.daily => PeriodRange(
          mode: mode,
          anchor: day,
          start: day,
          endExclusive: DateTime(day.year, day.month, day.day + 1),
        ),
      PeriodMode.weekly => () {
          final start = day.subtract(Duration(days: day.weekday - 1));
          return PeriodRange(
            mode: mode,
            anchor: start,
            start: start,
            endExclusive: DateTime(start.year, start.month, start.day + 7),
          );
        }(),
      PeriodMode.monthly => PeriodRange(
          mode: mode,
          anchor: DateTime(day.year, day.month),
          start: DateTime(day.year, day.month),
          endExclusive: DateTime(day.year, day.month + 1),
        ),
      PeriodMode.threeMonths => () {
          final qStartMonth = ((day.month - 1) ~/ 3) * 3 + 1;
          final s = DateTime(day.year, qStartMonth);
          return PeriodRange(
            mode: mode,
            anchor: s,
            start: s,
            endExclusive: DateTime(day.year, qStartMonth + 3),
          );
        }(),
      PeriodMode.sixMonths => () {
          final hStartMonth = day.month <= 6 ? 1 : 7;
          final s = DateTime(day.year, hStartMonth);
          return PeriodRange(
            mode: mode,
            anchor: s,
            start: s,
            endExclusive: DateTime(day.year, hStartMonth + 6),
          );
        }(),
      PeriodMode.yearly => PeriodRange(
          mode: mode,
          anchor: DateTime(day.year),
          start: DateTime(day.year),
          endExclusive: DateTime(day.year + 1),
        ),
      PeriodMode.ytd => PeriodRange(
          mode: mode,
          anchor: day,
          start: DateTime(day.year),
          endExclusive: DateTime(day.year, day.month, day.day + 1),
        ),
      PeriodMode.allTime => PeriodRange(
          mode: mode,
          anchor: day,
        ),
    };
  }

  PeriodRange shift(int delta) {
    if (mode == PeriodMode.allTime || mode == PeriodMode.ytd) return this;
    final next = switch (mode) {
      PeriodMode.daily => DateTime(anchor.year, anchor.month, anchor.day + delta),
      PeriodMode.weekly => DateTime(anchor.year, anchor.month, anchor.day + (delta * 7)),
      PeriodMode.monthly => DateTime(anchor.year, anchor.month + delta),
      PeriodMode.threeMonths => DateTime(anchor.year, anchor.month + (delta * 3)),
      PeriodMode.sixMonths => DateTime(anchor.year, anchor.month + (delta * 6)),
      PeriodMode.yearly => DateTime(anchor.year + delta),
      _ => anchor,
    };
    return PeriodRange.forMode(mode, next);
  }

  bool get canShift => mode != PeriodMode.allTime && mode != PeriodMode.ytd;

  /// True when shifting forward by one period does not enter a future period.
  bool canShiftNext([DateTime? now]) {
    if (!canShift) return false;
    final currentStart = PeriodRange.forMode(mode, now ?? DateTime.now()).start;
    final nextStart = shift(1).start;
    if (currentStart == null || nextStart == null) return false;
    return !nextStart.isAfter(currentStart);
  }

  /// True when this range matches the current period containing [now].
  bool isCurrent([DateTime? now]) {
    if (mode == PeriodMode.allTime) return true;
    final current = PeriodRange.forMode(mode, now ?? DateTime.now());
    return start == current.start && endExclusive == current.endExclusive;
  }

  String label() {
    return switch (mode) {
      PeriodMode.daily => DateFormat('EEE, MMM d, yyyy').format(anchor),
      PeriodMode.weekly => () {
          final s = start ?? anchor;
          final e = (endExclusive ?? s).subtract(const Duration(days: 1));
          return '${DateFormat('MMM d').format(s)} – ${DateFormat('MMM d, yyyy').format(e)}';
        }(),
      PeriodMode.monthly => DateFormat('MMMM yyyy').format(anchor),
      PeriodMode.threeMonths => 'Q${((anchor.month - 1) ~/ 3) + 1} ${anchor.year}',
      PeriodMode.sixMonths => '${anchor.month <= 6 ? 'H1' : 'H2'} ${anchor.year}',
      PeriodMode.yearly => '${anchor.year}',
      PeriodMode.ytd => 'YTD ${anchor.year}',
      PeriodMode.allTime => 'period.all_time'.tr(),
    };
  }

  /// Friendly day header (`Today` / `Yesterday` / `Dec 25, Friday`).
  static String formatDayHeader(DateTime date, {DateTime? now}) {
    final today = now ?? DateTime.now();
    final t = DateTime(today.year, today.month, today.day);
    final d = DateTime(date.year, date.month, date.day);
    if (d == t) return 'period.today'.tr();
    if (d == t.subtract(const Duration(days: 1))) return 'period.yesterday'.tr();
    return DateFormat('MMM d, EEEE').format(d);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PeriodRange &&
          mode == other.mode &&
          anchor == other.anchor &&
          start == other.start &&
          endExclusive == other.endExclusive;

  @override
  int get hashCode => Object.hash(mode, anchor, start, endExclusive);
}
