import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/settings/domain/repositories/settings_repository.dart';

class UpdateThemePresetUseCase {
  const UpdateThemePresetUseCase(this._settingsRepository);

  final SettingsRepository _settingsRepository;

  Future<Result<void>> call(String presetId) {
    return _settingsRepository.updateThemePreset(presetId);
  }
}
