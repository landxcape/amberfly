import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/constants/storage_keys.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/storage/secure_storage.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/features/settings/data/models/local/settings_local_model.dart';
import 'package:drift/drift.dart';
import 'package:flutter/services.dart';

abstract interface class SettingsLocalDataSource {
  Future<SettingsLocalModel> getSettings();
  Future<void> setSetting(String key, String value);
  Future<void> setAllowInsecureHttp(bool allow);
}

class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
  const SettingsLocalDataSourceImpl(
    this._db,
    this._secureStorage, {
    MethodChannel? systemChannel,
  }) : _systemChannel = systemChannel ??
            const MethodChannel(AppConstants.systemChannelName);

  final AppDatabase _db;
  final SecureStorage _secureStorage;
  final MethodChannel _systemChannel;

  static const Set<String> _validThemeModes = <String>{
    'system',
    'light',
    'dark',
  };

  @override
  Future<SettingsLocalModel> getSettings() async {
    final serverUrlRaw = await _secureStorage.read(StorageKeys.serverUrl);
    final patRaw = await _secureStorage.read(StorageKeys.personalAccessToken);
    final allowInsecureRaw = await _secureStorage.read(StorageKeys.allowInsecureHttp);

    final serverUrl = _nonEmptyOrNull(serverUrlRaw);
    final isConfigured = serverUrl != null && _nonEmptyOrNull(patRaw) != null;
    final allowInsecureHttp = allowInsecureRaw?.toLowerCase() == 'true';

    final settingRows = await _db.select(_db.appSettings).get();
    final map = <String, String>{
      for (final row in settingRows) row.key: row.value,
    };

    final pendingCountExp = _db.syncQueue.id.count();
    final pendingRow = await (_db.selectOnly(_db.syncQueue)
          ..addColumns([pendingCountExp])
          ..where(
            _db.syncQueue.status.isIn(
              const <String>[SyncQueueStatus.pending, SyncQueueStatus.inProgress],
            ),
          ))
        .getSingle();
    final pendingSyncCount = pendingRow.read(pendingCountExp) ?? 0;

    final failedCountExp = _db.syncQueue.id.count();
    final failedRow = await (_db.selectOnly(_db.syncQueue)
          ..addColumns([failedCountExp])
          ..where(_db.syncQueue.status.equals(SyncQueueStatus.failed)))
        .getSingle();
    final failedSyncCount = failedRow.read(failedCountExp) ?? 0;

    final themeRaw = map[StorageKeys.themeMode]?.toLowerCase() ?? 'system';
    final themeMode = _validThemeModes.contains(themeRaw) ? themeRaw : 'system';
    final customPaletteJson = _nonEmptyOrNull(map[StorageKeys.customPaletteJson]);
    final hasValidCustomPalette =
        CustomPaletteSpec.tryDecode(customPaletteJson) != null;
    final themePresetRaw = map[StorageKeys.themePreset]?.trim().toLowerCase() ??
        AppColors.defaultPresetId;
    final themePreset = (themePresetRaw == AppColors.customPresetId &&
                hasValidCustomPalette) ||
            AppColors.presetIds.contains(themePresetRaw)
        ? themePresetRaw
        : AppColors.defaultPresetId;

    return SettingsLocalModel(
      serverUrl: serverUrl,
      allowInsecureHttp: allowInsecureHttp,
      isConfigured: isConfigured,
      serverVersion: _nonEmptyOrNull(map[StorageKeys.serverVersion]),
      primaryCurrencyCode: _nonEmptyOrNull(map[StorageKeys.primaryCurrencyCode]) ?? AppConstants.fallbackCurrencyCode,
      primaryCurrencySymbol: _nonEmptyOrNull(map[StorageKeys.primaryCurrencySymbol]) ?? AppConstants.fallbackCurrencySymbol,
      primaryCurrencyDecimals: int.tryParse(map[StorageKeys.primaryCurrencyDecimals] ?? '') ?? AppConstants.defaultDecimalPlaces,
      lastSyncedAt: _parseDate(map[StorageKeys.lastSyncedAt]),
      lastBackupAt: _parseDate(map[StorageKeys.lastBackupAt]),
      pendingSyncCount: pendingSyncCount,
      failedSyncCount: failedSyncCount,
      hideBalances: map[StorageKeys.hideBalances]?.toLowerCase() == 'true',
      themeMode: themeMode,
      themePreset: themePreset,
      customPaletteJson: customPaletteJson,
      appVersion: await _readInstalledVersion(),
    );
  }

  Future<String> _readInstalledVersion() async {
    try {
      final version = await _systemChannel.invokeMethod<String>('getAppVersion');
      if (version != null && version.trim().isNotEmpty) {
        return version.trim();
      }
    } on PlatformException {
      // Fall back outside Android or in unit tests.
    } on MissingPluginException {
      // Fall back outside Android or in unit tests.
    }
    return AppConstants.appVersion;
  }

  @override
  Future<void> setSetting(String key, String value) async {
    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion.insert(
            key: key,
            value: value,
            updatedAt: DateTime.now().toUtc(),
          ),
        );
  }

  @override
  Future<void> setAllowInsecureHttp(bool allow) {
    return _secureStorage.write(StorageKeys.allowInsecureHttp, allow.toString());
  }

  String? _nonEmptyOrNull(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }

  DateTime? _parseDate(String? raw) {
    final value = _nonEmptyOrNull(raw);
    if (value == null) return null;
    return DateTime.tryParse(value);
  }
}
