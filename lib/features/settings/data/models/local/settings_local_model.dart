import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/features/settings/domain/entities/settings_entity.dart';

/// Local projection combining Drift app settings, sync queue counts, and secure storage flags.
class SettingsLocalModel {
  const SettingsLocalModel({
    this.serverUrl,
    this.allowInsecureHttp = false,
    this.isConfigured = false,
    this.serverVersion,
    this.primaryCurrencyCode = AppConstants.fallbackCurrencyCode,
    this.primaryCurrencySymbol = AppConstants.fallbackCurrencySymbol,
    this.primaryCurrencyDecimals = AppConstants.defaultDecimalPlaces,
    this.lastSyncedAt,
    this.lastBackupAt,
    this.pendingSyncCount = 0,
    this.failedSyncCount = 0,
    this.hideBalances = false,
    this.themeMode = 'system',
    this.themePreset = AppColors.defaultPresetId,
    this.customPaletteJson,
    this.appVersion = AppConstants.appVersion,
  });

  final String? serverUrl;
  final bool allowInsecureHttp;
  final bool isConfigured;
  final String? serverVersion;
  final String primaryCurrencyCode;
  final String primaryCurrencySymbol;
  final int primaryCurrencyDecimals;
  final DateTime? lastSyncedAt;
  final DateTime? lastBackupAt;
  final int pendingSyncCount;
  final int failedSyncCount;
  final bool hideBalances;
  final String themeMode;
  final String themePreset;
  final String? customPaletteJson;
  final String appVersion;

  SettingsEntity toEntity() {
    return SettingsEntity(
      serverUrl: serverUrl,
      allowInsecureHttp: allowInsecureHttp,
      isConfigured: isConfigured,
      serverVersion: serverVersion,
      primaryCurrencyCode: primaryCurrencyCode,
      primaryCurrencySymbol: primaryCurrencySymbol,
      primaryCurrencyDecimals: primaryCurrencyDecimals,
      lastSyncedAt: lastSyncedAt,
      lastBackupAt: lastBackupAt,
      pendingSyncCount: pendingSyncCount,
      failedSyncCount: failedSyncCount,
      hideBalances: hideBalances,
      themeMode: themeMode,
      themePreset: themePreset,
      customPaletteJson: customPaletteJson,
      appVersion: appVersion,
    );
  }
}
