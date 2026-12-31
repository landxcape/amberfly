/// Domain constants (snake_case values matching Firefly III & local DB schemas).
abstract final class TransactionTypes {
  const TransactionTypes._();

  static const String withdrawal = 'withdrawal';
  static const String deposit = 'deposit';
  static const String transfer = 'transfer';
  static const String openingBalance = 'opening balance';
  static const String reconciliation = 'reconciliation';

  static const List<String> userEditable = <String>[
    withdrawal,
    deposit,
    transfer,
  ];
}

abstract final class SyncStates {
  const SyncStates._();

  static const String synced = 'synced';
  static const String pendingCreate = 'pending_create';
  static const String pendingUpdate = 'pending_update';
  static const String pendingDelete = 'pending_delete';
  static const String failed = 'failed';

  static bool isDirty(String state) => state != synced;
}

abstract final class SyncQueueStatus {
  const SyncQueueStatus._();

  static const String pending = 'pending';
  static const String inProgress = 'in_progress';
  static const String failed = 'failed';
  static const String completed = 'completed';
}

abstract final class SyncEntityTypes {
  const SyncEntityTypes._();

  static const String transaction = 'transaction';
  static const String category = 'category';
  static const String account = 'account';
  static const String attachment = 'attachment';
}

abstract final class FireflyAccountTypes {
  const FireflyAccountTypes._();

  static const String asset = 'asset';
  static const String expense = 'expense';
  static const String revenue = 'revenue';
  static const String liability = 'liability';
  static const String liabilities = 'liabilities';
  static const String cash = 'cash';

  static bool isLiability(String type) =>
      type == liability || type == liabilities;

  static bool isAssetOrLiability(String type) =>
      type == asset || isLiability(type);

  static bool isWalletSelectableForType(String accountType, String txType) =>
      switch (txType) {
        TransactionTypes.reconciliation => accountType == asset,
        TransactionTypes.withdrawal ||
        TransactionTypes.deposit ||
        TransactionTypes.transfer =>
          isAssetOrLiability(accountType),
        _ => false,
      };

  static bool canTransferBetween(String sourceType, String destType) =>
      (sourceType == asset && destType == asset) ||
      (isLiability(sourceType) && isLiability(destType));
}

/// Generic Firefly III text-handling rules (matches server-side quirks).
abstract final class FireflyTextUtils {
  const FireflyTextUtils._();

  /// Server-side Laravel validation limit on `transactions.0.description`.
  static const int maxDescriptionLength = 1000;

  /// Default cap when auto-deriving a short description from multiline notes.
  static const int derivedDescriptionMaxLength = 120;

  static const int maxNotesLength = 32768;
  static const int maxShortNameLength = 255;
  static const int maxTagCount = 255;
  static const int maxCategoryNameLength = 100;
  static const int maxCategoryNotesLength = 65535;
  static const int maxMajorAmountExclusive = 10019092020;
  static const int minYear = 1970;

  static final RegExp _controlChars = RegExp(r'[\r\n\t\x15\x1E]+');
  static final RegExp _multiSpace = RegExp(r' {2,}');
  static final RegExp _hexColor6 = RegExp(r'^[0-9a-fA-F]{6}$');

  static String _safeTruncate(String s, int maxLength) {
    if (maxLength <= 0) return '';
    if (s.length <= maxLength) return s;
    var end = maxLength;
    final lastUnit = s.codeUnitAt(end - 1);
    if (lastUnit >= 0xD800 && lastUnit <= 0xDBFF) end--;
    return s.substring(0, end);
  }

  static String sanitizeDescription(String raw) =>
      raw.replaceAll(_controlChars, ' ').replaceAll(_multiSpace, ' ').trim();

  static String clampDescription(
    String raw, {
    int maxLength = maxDescriptionLength,
  }) =>
      _safeTruncate(sanitizeDescription(raw), maxLength).trimRight();

  static String clampShortName(
    String raw, {
    int maxLength = maxShortNameLength,
  }) =>
      _safeTruncate(sanitizeDescription(raw), maxLength).trimRight();

  static String clampNotes(String raw, {int maxLength = maxNotesLength}) {
    final trimmed = raw.trim();
    return trimmed.length > maxLength
        ? _safeTruncate(trimmed, maxLength).trimRight()
        : trimmed;
  }

  static String clampCategoryName(String raw) =>
      clampShortName(raw, maxLength: maxCategoryNameLength);

  static String clampCategoryNotes(String raw) =>
      clampNotes(raw, maxLength: maxCategoryNotesLength);

  static String? normalizeCategoryColor(String? raw) {
    if (raw == null) return null;
    final trimmed = raw.trim();
    final stripped = trimmed.startsWith('#') ? trimmed.substring(1) : trimmed;
    return _hexColor6.hasMatch(stripped) ? stripped : null;
  }

  static List<String> clampTags(Iterable<String> rawTags) {
    final seen = <String>{};
    final result = <String>[];
    for (final raw in rawTags) {
      if (result.length >= maxTagCount) break;
      final tag = clampShortName(raw);
      if (tag.isEmpty || !seen.add(tag)) continue;
      result.add(tag);
    }
    return result;
  }

  static String clampFilename(
    String raw, {
    int maxLength = maxShortNameLength,
  }) {
    final trimmed = raw.trim();
    if (maxLength <= 0) return '';
    if (trimmed.length <= maxLength) return trimmed;
    final dot = trimmed.lastIndexOf('.');
    if (dot > 0) {
      final ext = trimmed.substring(dot);
      if (ext.length < maxLength) {
        final base = _safeTruncate(trimmed.substring(0, dot), maxLength - ext.length);
        return '$base$ext';
      }
    }
    return _safeTruncate(trimmed, maxLength);
  }

  static bool isAmountWithinLimit(
    int amountMinor, {
    required int decimalPlaces,
  }) {
    final exp = decimalPlaces < 0 ? 0 : decimalPlaces;
    final limit = BigInt.from(maxMajorAmountExclusive) * BigInt.from(10).pow(exp);
    return BigInt.from(amountMinor).abs() < limit;
  }

  /// Derives a short single-line description from the first non-empty line of [notes].
  static String deriveDescriptionFromNotes(
    String notes, {
    int maxLength = derivedDescriptionMaxLength,
  }) {
    final firstLine = notes
        .split('\n')
        .map((l) => l.trim())
        .firstWhere((l) => l.isNotEmpty, orElse: () => '');
    return firstLine.isEmpty ? '' : clampDescription(firstLine, maxLength: maxLength);
  }

  /// Strips control chars with empty string (matching Firefly III's server behavior)
  /// so multiline notes compare equal to Firefly's flattened description.
  static String normalizeDescriptionForCompare(String raw) =>
      raw.replaceAll(_controlChars, '').trim();
}
