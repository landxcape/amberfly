import 'package:amberfly/core/constants/storage_keys.dart';
import 'package:amberfly/core/error/error_handler.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/settings/data/data_sources/local_data_sources/settings_local_data_source.dart';
import 'package:amberfly/features/settings/data/data_sources/remote_data_sources/app_update_remote_data_source.dart';
import 'package:amberfly/features/settings/domain/entities/app_update_info.dart';
import 'package:amberfly/features/settings/domain/entities/settings_entity.dart';
import 'package:amberfly/features/settings/domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  const SettingsRepositoryImpl(
    this._localDataSource, [
    this._updateRemoteDataSource,
  ]);

  final SettingsLocalDataSource _localDataSource;
  final AppUpdateRemoteDataSource? _updateRemoteDataSource;

  static const Set<String> _validThemeModes = <String>{
    'system',
    'light',
    'dark',
  };

  @override
  Future<Result<SettingsEntity>> getSettings() {
    return ErrorHandler.guard(() async {
      final model = await _localDataSource.getSettings();
      return model.toEntity();
    });
  }

  @override
  Future<Result<void>> updateHideBalances(bool hide) {
    return ErrorHandler.guard(() async {
      await _localDataSource.setSetting(
        StorageKeys.hideBalances,
        hide.toString(),
      );
    });
  }

  @override
  Future<Result<void>> updateThemeMode(String mode) {
    return ErrorHandler.guard(() async {
      final normalized = mode.trim().toLowerCase();
      if (!_validThemeModes.contains(normalized)) {
        throw FormatException('Unsupported theme mode: $mode');
      }
      await _localDataSource.setSetting(
        StorageKeys.themeMode,
        normalized,
      );
    });
  }

  @override
  Future<Result<void>> updateThemePreset(String presetId) {
    return ErrorHandler.guard(() async {
      final normalized = presetId.trim().toLowerCase();
      if (normalized != AppColors.customPresetId &&
          !AppColors.presetIds.contains(normalized)) {
        throw FormatException('Unsupported theme preset: $presetId');
      }
      await _localDataSource.setSetting(
        StorageKeys.themePreset,
        normalized,
      );
    });
  }

  @override
  Future<Result<void>> updateCustomPalette(String json) {
    return ErrorHandler.guard(() async {
      final spec = CustomPaletteSpec.tryDecode(json);
      if (spec == null) {
        throw const FormatException('Invalid custom palette specification');
      }
      await _localDataSource.setSetting(
        StorageKeys.customPaletteJson,
        spec.toJsonString(),
      );
      await _localDataSource.setSetting(
        StorageKeys.themePreset,
        AppColors.customPresetId,
      );
    });
  }

  @override
  Future<Result<void>> updateInsecureHttp(bool allow) {
    return ErrorHandler.guard(() async {
      await _localDataSource.setAllowInsecureHttp(allow);
    });
  }

  @override
  Future<Result<AppUpdateInfo>> checkForUpdate() {
    return ErrorHandler.guard(() async {
      final remote = _updateRemoteDataSource;
      if (remote == null) {
        throw StateError('Update checker is not configured');
      }
      return remote.checkLatestRelease();
    });
  }

  @override
  Future<Result<void>> openExternalUrl(String url) {
    return ErrorHandler.guard(() async {
      final remote = _updateRemoteDataSource;
      if (remote == null) {
        throw StateError('External link handler is not configured');
      }
      await remote.openExternalUrl(url);
    });
  }
}
