import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/connection/domain/entities/connection_entity.dart';
import 'package:amberfly/features/connection/domain/repositories/connection_repository.dart';

class ProbeAndSaveConnectionUseCase {
  const ProbeAndSaveConnectionUseCase(this._connectionRepository);

  final ConnectionRepository _connectionRepository;

  Future<Result<ConnectionEntity>> call({
    required String serverUrl,
    required String token,
    required bool allowInsecureHttp,
  }) {
    return _connectionRepository.probeAndSaveConnection(
      serverUrl: serverUrl,
      token: token,
      allowInsecureHttp: allowInsecureHttp,
    );
  }
}
