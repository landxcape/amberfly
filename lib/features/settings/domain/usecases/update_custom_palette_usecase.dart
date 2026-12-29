import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/settings/domain/repositories/settings_repository.dart';

class UpdateCustomPaletteUseCase {
  const UpdateCustomPaletteUseCase(this._settingsRepository);

  final SettingsRepository _settingsRepository;

  Future<Result<void>> call(String json) {
    return _settingsRepository.updateCustomPalette(json);
  }
}
