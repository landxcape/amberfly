import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/settings/domain/repositories/settings_repository.dart';

class UpdateHideBalancesUseCase {
  const UpdateHideBalancesUseCase(this._settingsRepository);

  final SettingsRepository _settingsRepository;

  Future<Result<void>> call(bool hide) {
    return _settingsRepository.updateHideBalances(hide);
  }
}
