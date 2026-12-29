part of 'csv_importer.dart';

final RegExp _dateTimeLocalPattern = RegExp(
  r'^(\d{4})-(\d{2})-(\d{2})(?:[ T](\d{2}):(\d{2})(?::(\d{2}))?)?$',
);

const Map<String, int> _monthMap = <String, int>{
  'jan': 1,
  'january': 1,
  'feb': 2,
  'february': 2,
  'mar': 3,
  'march': 3,
  'apr': 4,
  'april': 4,
  'may': 5,
  'jun': 6,
  'june': 6,
  'jul': 7,
  'july': 7,
  'aug': 8,
  'august': 8,
  'sep': 9,
  'sept': 9,
  'september': 9,
  'oct': 10,
  'october': 10,
  'nov': 11,
  'november': 11,
  'dec': 12,
  'december': 12,
};

final RegExp _mmmDYyyyHmAmPmPattern = RegExp(
  r'^([A-Za-z]+)\s+(\d{1,2}),\s*(\d{4})(?:\s+(\d{1,2}):(\d{2})(?::(\d{2}))?\s*([APap][Mm])?)?$',
);

final RegExp _dmySlashDashPattern = RegExp(
  r'^(\d{1,2})[/-](\d{1,2})[/-](\d{4})(?:\s+(\d{1,2}):(\d{2})(?::(\d{2}))?\s*([APap][Mm])?)?$',
);

_ParsedDateResult? _parseCsvDateWithLocalDay(
  String raw, {
  String dateFormat = 'iso',
}) {
  final trimmed = raw.trim();
  if (trimmed.isEmpty) return null;

  String two(int n) => n.toString().padLeft(2, '0');
  String formatDay(int y, int m, int d) =>
      '${y.toString().padLeft(4, '0')}-${two(m)}-${two(d)}';

  DateTime? buildValidatedLocal(
    int y,
    int m,
    int d,
    int hour,
    int minute,
    int second,
  ) {
    final candidate = DateTime(y, m, d, hour, minute, second);
    if (candidate.year != y ||
        candidate.month != m ||
        candidate.day != d ||
        candidate.hour != hour ||
        candidate.minute != minute ||
        candidate.second != second) {
      return null;
    }
    return candidate;
  }

  int? adjustAmPm(int hour, String? amPm) {
    if (amPm == null) return hour;
    if (hour < 1 || hour > 12) return null;
    final upper = amPm.toUpperCase();
    if (upper == 'AM') return hour == 12 ? 0 : hour;
    if (upper == 'PM') return hour == 12 ? 12 : hour + 12;
    return null;
  }

  final fmtLower = dateFormat.trim().toLowerCase();

  // Custom non-ISO formats (e.g. "MMM d, yyyy h:mm a", "dd/MM/yyyy HH:mm", "MM/dd/yyyy").
  if (fmtLower != 'iso' && fmtLower.isNotEmpty) {
    final mmmMatch = _mmmDYyyyHmAmPmPattern.firstMatch(trimmed);
    if (mmmMatch != null) {
      final month = _monthMap[mmmMatch.group(1)!.toLowerCase()];
      final day = int.tryParse(mmmMatch.group(2)!);
      final year = int.tryParse(mmmMatch.group(3)!);
      final rawHour = int.tryParse(mmmMatch.group(4) ?? '0');
      final minute = int.tryParse(mmmMatch.group(5) ?? '0');
      final second = int.tryParse(mmmMatch.group(6) ?? '0');
      final hour =
          rawHour != null ? adjustAmPm(rawHour, mmmMatch.group(7)) : null;
      if (month != null &&
          day != null &&
          year != null &&
          hour != null &&
          minute != null &&
          second != null) {
        final local =
            buildValidatedLocal(year, month, day, hour, minute, second);
        if (local != null) {
          return _ParsedDateResult(
            utc: local.toUtc(),
            localDay: formatDay(year, month, day),
          );
        }
      }
    }

    final slashMatch = _dmySlashDashPattern.firstMatch(trimmed);
    if (slashMatch != null) {
      final p1 = int.tryParse(slashMatch.group(1)!);
      final p2 = int.tryParse(slashMatch.group(2)!);
      final year = int.tryParse(slashMatch.group(3)!);
      final rawHour = int.tryParse(slashMatch.group(4) ?? '0');
      final minute = int.tryParse(slashMatch.group(5) ?? '0');
      final second = int.tryParse(slashMatch.group(6) ?? '0');
      final hour =
          rawHour != null ? adjustAmPm(rawHour, slashMatch.group(7)) : null;
      if (p1 != null &&
          p2 != null &&
          year != null &&
          hour != null &&
          minute != null &&
          second != null) {
        final monthFirst = fmtLower.startsWith('m');
        final month = monthFirst ? p1 : p2;
        final day = monthFirst ? p2 : p1;
        final local =
            buildValidatedLocal(year, month, day, hour, minute, second);
        if (local != null) {
          return _ParsedDateResult(
            utc: local.toUtc(),
            localDay: formatDay(year, month, day),
          );
        }
      }
    }
  }

  final localMatch = _dateTimeLocalPattern.firstMatch(trimmed);
  if (localMatch != null) {
    final year = int.tryParse(localMatch.group(1)!);
    final month = int.tryParse(localMatch.group(2)!);
    final day = int.tryParse(localMatch.group(3)!);
    final hour = int.tryParse(localMatch.group(4) ?? '0');
    final minute = int.tryParse(localMatch.group(5) ?? '0');
    final second = int.tryParse(localMatch.group(6) ?? '0');
    if (year == null ||
        month == null ||
        day == null ||
        hour == null ||
        minute == null ||
        second == null) {
      return null;
    }
    final candidate =
        buildValidatedLocal(year, month, day, hour, minute, second);
    if (candidate == null) return null;
    return _ParsedDateResult(
      utc: candidate.toUtc(),
      localDay: formatDay(year, month, day),
    );
  }

  final parsedIso = DateTime.tryParse(trimmed);
  if (parsedIso == null) return null;
  final utc = parsedIso.toUtc();
  final local = parsedIso.isUtc ? utc.toLocal() : parsedIso;
  return _ParsedDateResult(
    utc: utc,
    localDay: formatDay(local.year, local.month, local.day),
  );
}

String _formatMinuteKey(DateTime instant) {
  final utc = instant.toUtc();
  String two(int n) => n.toString().padLeft(2, '0');
  return '${utc.year.toString().padLeft(4, '0')}-'
      '${two(utc.month)}-${two(utc.day)}T'
      '${two(utc.hour)}:${two(utc.minute)}';
}

List<String> _parseCsvTags(String raw) {
  if (raw.trim().isEmpty) return const <String>[];
  final seen = <String>{};
  final result = <String>[];
  for (final part in raw.split(',')) {
    final tag = part.trim();
    if (tag.isNotEmpty && seen.add(tag)) {
      result.add(tag);
    }
  }
  return result;
}
