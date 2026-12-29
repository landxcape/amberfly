import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/connection/domain/entities/connection_entity.dart';
import 'package:amberfly/features/connection/domain/repositories/connection_repository.dart';

class GetConnectionUseCase {
  const GetConnectionUseCase(this._connectionRepository);

  final ConnectionRepository _connectionRepository;

  Future<Result<ConnectionEntity>> call() {
    return _connectionRepository.getConnection();
  }
}
