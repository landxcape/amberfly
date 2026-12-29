import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/settings/domain/repositories/settings_repository.dart';

class UpdateThemeModeUseCase {
  const UpdateThemeModeUseCase(this._settingsRepository);

  final SettingsRepository _settingsRepository;

  Future<Result<void>> call(String mode) {
    return _settingsRepository.updateThemeMode(mode);
  }
}
