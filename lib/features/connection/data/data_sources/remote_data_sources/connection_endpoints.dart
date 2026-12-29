import 'package:amberfly/core/network/api_endpoints.dart';

abstract final class ConnectionEndpoints {
  const ConnectionEndpoints._();

  static const String about = ApiEndpoints.about;
  static const String configuration = ApiEndpoints.configuration;
}
