import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/settings/domain/entities/app_update_info.dart';
import 'package:amberfly/features/settings/domain/repositories/settings_repository.dart';

class CheckForUpdateUseCase {
  const CheckForUpdateUseCase(this._repository);

  final SettingsRepository _repository;

  Future<Result<AppUpdateInfo>> call() => _repository.checkForUpdate();
}
