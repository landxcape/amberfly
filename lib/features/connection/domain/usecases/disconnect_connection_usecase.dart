import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/connection/domain/repositories/connection_repository.dart';
import 'package:fpdart/fpdart.dart';

class DisconnectConnectionUseCase {
  const DisconnectConnectionUseCase(this._connectionRepository);

  final ConnectionRepository _connectionRepository;

  Future<Result<Unit>> call() {
    return _connectionRepository.disconnect();
  }
}
