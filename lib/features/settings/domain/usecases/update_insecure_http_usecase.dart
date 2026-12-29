import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/settings/domain/repositories/settings_repository.dart';

class UpdateInsecureHttpUseCase {
  const UpdateInsecureHttpUseCase(this._settingsRepository);

  final SettingsRepository _settingsRepository;

  Future<Result<void>> call(bool allow) {
    return _settingsRepository.updateInsecureHttp(allow);
  }
}
