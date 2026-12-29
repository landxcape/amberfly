import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/connection/domain/entities/connection_entity.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class ConnectionRepository {
  Future<Result<ConnectionEntity>> getConnection();

  Future<Result<ConnectionEntity>> probeAndSaveConnection({
    required String serverUrl,
    required String token,
    required bool allowInsecureHttp,
  });

  Future<Result<Unit>> disconnect();
}
