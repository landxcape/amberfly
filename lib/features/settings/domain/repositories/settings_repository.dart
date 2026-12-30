import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/settings/domain/entities/app_update_info.dart';
import 'package:amberfly/features/settings/domain/entities/settings_entity.dart';

abstract interface class SettingsRepository {
  Future<Result<SettingsEntity>> getSettings();
  Future<Result<void>> updateHideBalances(bool hide);
  Future<Result<void>> updateThemeMode(String mode);
  Future<Result<void>> updateThemePreset(String presetId);
  Future<Result<void>> updateCustomPalette(String json);
  Future<Result<void>> updateInsecureHttp(bool allow);
  Future<Result<AppUpdateInfo>> checkForUpdate();
  Future<Result<void>> openExternalUrl(String url);
}
