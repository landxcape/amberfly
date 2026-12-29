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
}

/// Generic Firefly III text-handling rules (matches server-side quirks).
abstract final class FireflyTextUtils {
  const FireflyTextUtils._();

  static String sanitizeDescription(String raw) =>
      raw.replaceAll(RegExp(r'[\r\n]+'), ' ').replaceAll(RegExp(r' {2,}'), ' ').trim();

  /// Strips `\r`/`\n` with empty string (matching Firefly III's server behavior)
  /// so multiline notes compare equal to Firefly's flattened description.
  static String normalizeDescriptionForCompare(String raw) =>
      raw.replaceAll(RegExp(r'[\r\n]+'), '').trim();
}
