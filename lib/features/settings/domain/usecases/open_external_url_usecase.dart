import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/settings/domain/repositories/settings_repository.dart';

class OpenExternalUrlUseCase {
  const OpenExternalUrlUseCase(this._repository);

  final SettingsRepository _repository;

  Future<Result<void>> call(String url) => _repository.openExternalUrl(url);
}
