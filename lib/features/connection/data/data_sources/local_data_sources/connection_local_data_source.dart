import 'package:amberfly/core/constants/storage_keys.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/storage/secure_storage.dart';
import 'package:amberfly/features/connection/data/models/local/connection_local_model.dart';

abstract interface class ConnectionLocalDataSource {
  Future<ConnectionLocalModel> getConnection();

  Future<void> saveConnection({
    required String serverUrl,
    required String token,
    required bool allowInsecureHttp,
    String? serverVersion,
    String? apiVersion,
    String? serverConfigJson,
  });

  Future<void> clearConnection();
}

class ConnectionLocalDataSourceImpl implements ConnectionLocalDataSource {
  const ConnectionLocalDataSourceImpl(
    this._secureStorage,
    this._db,
  );

  final SecureStorage _secureStorage;
  final AppDatabase _db;

  @override
  Future<ConnectionLocalModel> getConnection() async {
    final serverUrl = await _secureStorage.read(StorageKeys.serverUrl);
    final token = await _secureStorage.read(StorageKeys.personalAccessToken);
    final allowHttpRaw = await _secureStorage.read(StorageKeys.allowInsecureHttp);

    final settingsRows = await (_db.select(_db.appSettings)
          ..where(
            (t) => t.key.isIn(const [
              StorageKeys.serverVersion,
              StorageKeys.apiVersion,
              StorageKeys.serverConfigJson,
            ]),
          ))
        .get();

    String? serverVersion;
    String? apiVersion;
    String? serverConfigJson;
    DateTime? latestUpdated;

    for (final row in settingsRows) {
      if (row.key == StorageKeys.serverVersion) {
        serverVersion = row.value.isNotEmpty ? row.value : null;
      } else if (row.key == StorageKeys.apiVersion) {
        apiVersion = row.value.isNotEmpty ? row.value : null;
      } else if (row.key == StorageKeys.serverConfigJson) {
        serverConfigJson = row.value.isNotEmpty ? row.value : null;
      }
      if (latestUpdated == null || row.updatedAt.isAfter(latestUpdated)) {
        latestUpdated = row.updatedAt;
      }
    }

    return ConnectionLocalModel(
      serverUrl: serverUrl,
      token: token,
      allowInsecureHttp: allowHttpRaw == 'true',
      serverVersion: serverVersion,
      apiVersion: apiVersion,
      serverConfigJson: serverConfigJson,
      lastProbedAt: latestUpdated,
    );
  }

  @override
  Future<void> saveConnection({
    required String serverUrl,
    required String token,
    required bool allowInsecureHttp,
    String? serverVersion,
    String? apiVersion,
    String? serverConfigJson,
  }) async {
    await _secureStorage.write(StorageKeys.serverUrl, serverUrl);
    await _secureStorage.write(StorageKeys.personalAccessToken, token);
    await _secureStorage.write(
      StorageKeys.allowInsecureHttp,
      allowInsecureHttp ? 'true' : 'false',
    );

    final now = DateTime.now();
    await _db.transaction(() async {
      if (serverVersion != null && serverVersion.isNotEmpty) {
        await _upsertSetting(StorageKeys.serverVersion, serverVersion, now);
      }
      if (apiVersion != null && apiVersion.isNotEmpty) {
        await _upsertSetting(StorageKeys.apiVersion, apiVersion, now);
      }
      if (serverConfigJson != null && serverConfigJson.isNotEmpty) {
        await _upsertSetting(StorageKeys.serverConfigJson, serverConfigJson, now);
      }
    });
  }

  @override
  Future<void> clearConnection() async {
    await _secureStorage.delete(StorageKeys.serverUrl);
    await _secureStorage.delete(StorageKeys.personalAccessToken);
    await _secureStorage.delete(StorageKeys.allowInsecureHttp);

    await (_db.delete(_db.appSettings)
          ..where(
            (t) => t.key.isIn(const [
              StorageKeys.serverVersion,
              StorageKeys.apiVersion,
              StorageKeys.serverConfigJson,
            ]),
          ))
        .go();
  }

  Future<void> _upsertSetting(String key, String value, DateTime updatedAt) {
    return _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion.insert(
            key: key,
            value: value,
            updatedAt: updatedAt,
          ),
        );
  }
}
