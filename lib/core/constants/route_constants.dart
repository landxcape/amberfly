class RouteConstants {
  const RouteConstants._();

  static const String root = '/';
  static const String ledger = '/ledger';
  static const String analysis = '/analysis';
  static const String search = '/search';
  static const String accounts = '/accounts';
  static const String more = '/more';
  static const String onboarding = '/onboarding';
  static const String accountDetail = '/accounts/:id';
  static const String categories = '/categories';
  static const String transactionNew = '/transactions/new';
  static const String transactionEdit = '/transactions/:id/edit';
  static const String settings = '/settings';
  static const String settingsSyncQueue = '/settings/sync-queue';
  static const String settingsConnection = '/settings/connection';
  static const String settingsBackup = '/settings/backup';
  static const String settingsPalette = '/settings/palette';

  static String accountDetailPath(String id) => '/accounts/$id';
  static String transactionEditPath(String id) => '/transactions/$id/edit';
  static String transactionDuplicatePath(String id) => '/transactions/new?duplicate=$id';
  static String searchPath({
    String? categoryId,
    String? budgetId,
    String? tag,
    bool unbudgetedOnly = false,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    final params = <String, String>{
      if (categoryId != null && categoryId.isNotEmpty) 'categoryId': categoryId,
      if (budgetId != null && budgetId.isNotEmpty) 'budgetId': budgetId,
      if (tag != null && tag.isNotEmpty) 'tag': tag,
      if (unbudgetedOnly) 'unbudgetedOnly': 'true',
      if (startDate != null) 'start': startDate.toIso8601String(),
      if (endDate != null) 'end': endDate.toIso8601String(),
    };
    if (params.isEmpty) return search;
    return Uri(path: search, queryParameters: params).toString();
  }
}
