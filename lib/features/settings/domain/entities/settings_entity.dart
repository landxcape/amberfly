import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_entity.freezed.dart';

/// Domain entity representing local preferences, connection status, and instance metadata.
@freezed
sealed class SettingsEntity with _$SettingsEntity {
  const factory SettingsEntity({
    String? serverUrl,
    @Default(false) bool allowInsecureHttp,
    @Default(false) bool isConfigured,
    String? serverVersion,
    @Default(AppConstants.fallbackCurrencyCode) String primaryCurrencyCode,
    @Default(AppConstants.fallbackCurrencySymbol) String primaryCurrencySymbol,
    @Default(AppConstants.defaultDecimalPlaces) int primaryCurrencyDecimals,
    DateTime? lastSyncedAt,
    DateTime? lastBackupAt,
    @Default(0) int pendingSyncCount,
    @Default(0) int failedSyncCount,
    @Default(false) bool hideBalances,
    @Default('system') String themeMode,
    @Default(AppColors.defaultPresetId) String themePreset,
    String? customPaletteJson,
    @Default(AppConstants.appVersion) String appVersion,
  }) = _SettingsEntity;
}
