import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/settings/domain/entities/settings_entity.dart';
import 'package:amberfly/features/settings/domain/repositories/settings_repository.dart';

class GetSettingsUseCase {
  const GetSettingsUseCase(this._settingsRepository);

  final SettingsRepository _settingsRepository;

  Future<Result<SettingsEntity>> call() {
    return _settingsRepository.getSettings();
  }
}
