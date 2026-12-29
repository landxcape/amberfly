class StorageKeys {
  const StorageKeys._();

  // Secure storage (flutter_secure_storage)
  static const String serverUrl = 'amberfly.server_url';
  static const String personalAccessToken = 'amberfly.pat';
  static const String allowInsecureHttp = 'amberfly.allow_insecure_http';

  // Non-sensitive app settings (Drift app_settings table)
  static const String primaryCurrencyCode = 'primary_currency_code';
  static const String primaryCurrencySymbol = 'primary_currency_symbol';
  static const String primaryCurrencyDecimals = 'primary_currency_decimals';
  static const String serverVersion = 'server_version';
  static const String apiVersion = 'api_version';
  static const String lastSyncedAt = 'last_synced_at';
  static const String lastFullSyncAt = 'last_full_sync_at';
  static const String lastBackupAt = 'last_backup_at';
  static const String lastUsedSourceAccountId = 'last_used_source_account_id';
  static const String lastUsedDestinationAccountId = 'last_used_destination_account_id';
  static const String lastUsedCategoryId = 'last_used_category_id';
  static const String lastUsedTransactionType = 'last_used_transaction_type';
  static const String themeMode = 'theme_mode';
  static const String themePreset = 'theme_preset';
  static const String customPaletteJson = 'custom_palette_json';
  static const String categoryIconsJson = 'category_icons_json';
  static const String hideBalances = 'hide_balances';
  static const String recordsPeriodMode = 'records_period_mode';
  static const String recordsShowTotal = 'records_show_total';
  static const String recordsCarryOver = 'records_carry_over';
  static const String serverConfigJson = 'server_config_json';
  static const String csvImportConfigJson = 'csv_import_config_json';
}
