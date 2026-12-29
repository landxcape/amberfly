import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';

class AccountTransactionRecord {
  const AccountTransactionRecord({
    required this.localId,
    required this.type,
    required this.date,
    required this.amountMinor,
    required this.currencyCode,
    required this.currencySymbol,
    required this.currencyDecimalPlaces,
    required this.description,
    required this.syncState,
    this.sourceId,
    this.sourceName,
    this.destinationId,
    this.destinationName,
    this.categoryName,
    this.notes,
    this.lastError,
  });

  final String localId;
  final String type;
  final DateTime date;
  final int amountMinor;
  final String currencyCode;
  final String currencySymbol;
  final int currencyDecimalPlaces;
  final String description;
  final String syncState;
  final String? sourceId;
  final String? sourceName;
  final String? destinationId;
  final String? destinationName;
  final String? categoryName;
  final String? notes;
  final String? lastError;
}

class AccountTransactionsPage {
  const AccountTransactionsPage({
    required this.account,
    required this.records,
    required this.totalCount,
    required this.hasMore,
    this.nextCursorDate,
    this.nextCursorLocalId,
  });

  final AccountEntity? account;
  final List<AccountTransactionRecord> records;
  final int totalCount;
  final bool hasMore;
  final DateTime? nextCursorDate;
  final String? nextCursorLocalId;
}
