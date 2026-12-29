enum ServerReachability {
  unknown,
  reachable,
  offline,
  serverUnreachable,
  authFailed,
  notConfigured,
}

abstract interface class NetworkInfo {
  Future<bool> get isConnected;

  Future<bool> get hasInternetAccess;

  Stream<bool> get onConnectivityChanged;
}
