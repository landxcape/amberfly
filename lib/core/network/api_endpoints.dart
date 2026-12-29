abstract final class ApiEndpoints {
  const ApiEndpoints._();

  static const String about = '/about';
  static const String configuration = '/configuration';
  static const String currencies = '/currencies';
  static const String accounts = '/accounts';
  static const String accountById = '/accounts/{id}';
  static const String categories = '/categories';
  static const String categoryById = '/categories/{id}';
  static const String budgets = '/budgets';
  static const String budgetLimits = '/budget-limits';
  static const String bills = '/bills';
  static const String piggyBanks = '/piggy-banks';
  static const String tags = '/tags';
  static const String transactions = '/transactions';
  static const String transactionById = '/transactions/{id}';
  static const String transactionAttachments = '/transactions/{id}/attachments';
  static const String transactionJournalLinks = '/transaction-journals/{id}/links';
  static const String linkTypes = '/link-types';
  static const String transactionLinks = '/transaction-links';
  static const String attachments = '/attachments';
  static const String attachmentById = '/attachments/{id}';
  static const String attachmentUpload = '/attachments/{id}/upload';
  static const String attachmentDownload = '/attachments/{id}/download';
  static const String searchTransactions = '/search/transactions';
}
