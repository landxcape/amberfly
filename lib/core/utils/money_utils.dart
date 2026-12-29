/// Exact integer minor-unit math and formatting for monetary amounts.
///
/// Avoids IEEE-754 floating-point drift by parsing and formatting decimal
/// strings directly with integer arithmetic.
class MoneyUtils {
  const MoneyUtils._();

  /// Parses a decimal string like `"123.45"` or `"-10.5"` into integer minor units.
  /// Returns `null` if the string is empty or malformed.
  static int? parseToMinor(String? raw, {required int decimalPlaces}) {
    if (raw == null) return null;
    final trimmed = raw.trim().replaceAll(',', '');
    if (trimmed.isEmpty) return null;

    final negative = trimmed.startsWith('-');
    final unsigned = (negative || trimmed.startsWith('+')) ? trimmed.substring(1) : trimmed;
    if (unsigned.isEmpty) return null;

    final parts = unsigned.split('.');
    if (parts.length > 2) return null;

    final wholeStr = parts[0].isEmpty ? '0' : parts[0];
    final fracRaw = parts.length == 2 ? parts[1] : '';
    if (!_digitsOnly(wholeStr) || (fracRaw.isNotEmpty && !_digitsOnly(fracRaw))) {
      return null;
    }

    final safeDecimals = decimalPlaces < 0 ? 0 : decimalPlaces;
    final scale = _pow10(safeDecimals);
    final whole = int.tryParse(wholeStr);
    if (whole == null) return null;

    int frac = 0;
    if (safeDecimals > 0) {
      final padded = fracRaw.padRight(safeDecimals, '0');
      final truncated = padded.substring(0, safeDecimals);
      frac = int.tryParse(truncated) ?? 0;
      if (padded.length > safeDecimals) {
        final nextDigit = int.tryParse(padded[safeDecimals]) ?? 0;
        if (nextDigit >= 5) {
          frac += 1;
        }
      }
    } else if (fracRaw.isNotEmpty) {
      final nextDigit = int.tryParse(fracRaw[0]) ?? 0;
      if (nextDigit >= 5) {
        frac = 1;
      }
    }

    final absMinor = whole * scale + frac;
    return negative && absMinor != 0 ? -absMinor : absMinor;
  }

  /// Formats integer minor units as a plain Firefly-compatible decimal string (e.g. `"123.45"`).
  static String toApiDecimalString(int minorUnits, {required int decimalPlaces}) {
    final safeDecimals = decimalPlaces < 0 ? 0 : decimalPlaces;
    final negative = minorUnits < 0;
    final absVal = minorUnits.abs();
    final scale = _pow10(safeDecimals);
    final whole = absVal ~/ scale;
    final sign = negative ? '-' : '';
    if (safeDecimals == 0) {
      return '$sign$whole';
    }
    final frac = (absVal % scale).toString().padLeft(safeDecimals, '0');
    return '$sign$whole.$frac';
  }

  /// Formats integer minor units for UI display with thousands separators,
  /// currency symbol/code, and optional explicit `+`/`-` sign.
  static String format(
    int minorUnits, {
    required String currencyCode,
    required String currencySymbol,
    required int decimalPlaces,
    bool showSign = false,
  }) {
    final safeDecimals = decimalPlaces < 0 ? 0 : decimalPlaces;
    final negative = minorUnits < 0;
    final absVal = minorUnits.abs();
    final scale = _pow10(safeDecimals);
    final whole = absVal ~/ scale;
    final groupedWhole = _groupThousands(whole.toString());
    final frac = safeDecimals == 0 ? '' : '.${(absVal % scale).toString().padLeft(safeDecimals, '0')}';

    final sign = negative
        ? '-'
        : (showSign && minorUnits > 0 ? '+' : '');
    final prefix = currencySymbol.trim().isNotEmpty ? currencySymbol.trim() : currencyCode.trim();
    return '$sign$prefix $groupedWhole$frac';
  }

  /// Formats a positive amount with explicit semantic sign for transaction type.
  static String formatTransaction(
    int amountMinor, {
    required String type,
    required String currencyCode,
    required String currencySymbol,
    required int decimalPlaces,
  }) {
    final absMinor = amountMinor.abs();
    final formatted = format(
      absMinor,
      currencyCode: currencyCode,
      currencySymbol: currencySymbol,
      decimalPlaces: decimalPlaces,
    );
    return switch (type) {
      'deposit' => '+$formatted',
      'withdrawal' => '-$formatted',
      _ => formatted,
    };
  }

  static String _groupThousands(String digits) {
    if (digits.length <= 3) return digits;
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      final remaining = digits.length - i;
      buffer.write(digits[i]);
      if (remaining > 1 && remaining % 3 == 1) {
        buffer.write(',');
      }
    }
    return buffer.toString();
  }

  static int _pow10(int exp) {
    var result = 1;
    for (var i = 0; i < exp; i++) {
      result *= 10;
    }
    return result;
  }

  static bool _digitsOnly(String s) {
    if (s.isEmpty) return false;
    for (var i = 0; i < s.length; i++) {
      final code = s.codeUnitAt(i);
      if (code < 48 || code > 57) return false;
    }
    return true;
  }
}
