import 'dart:io';

import 'package:amberfly/core/constants/storage_keys.dart';
import 'package:amberfly/core/network/network_info.dart';
import 'package:amberfly/core/storage/secure_storage.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

typedef SocketConnector = Future<Socket> Function(
  String host,
  int port, {
  Duration? timeout,
});

class NetworkInfoImpl implements NetworkInfo {
  const NetworkInfoImpl(
    this._connection, {
    this._secureStorage,
    SocketConnector? socketConnector,
    this._probeTimeout = const Duration(seconds: 3),
  }) : _socketConnector = socketConnector ?? Socket.connect;

  final InternetConnection _connection;
  final SecureStorage? _secureStorage;
  final SocketConnector _socketConnector;
  final Duration _probeTimeout;

  @override
  Future<bool> get isConnected async {
    final storage = _secureStorage;
    if (storage == null) return _connection.hasInternetAccess;

    final rawUrl = await storage.read(StorageKeys.serverUrl);
    if (rawUrl == null || rawUrl.trim().isEmpty) {
      return _connection.hasInternetAccess;
    }

    final uri = Uri.tryParse(rawUrl.trim());
    final scheme = uri?.scheme.toLowerCase();
    if (uri == null ||
        uri.host.isEmpty ||
        (scheme != 'http' && scheme != 'https')) {
      return _connection.hasInternetAccess;
    }

    final port = uri.hasPort && uri.port > 0
        ? uri.port
        : (scheme == 'https' ? 443 : 80);

    try {
      final socket = await _socketConnector(
        uri.host,
        port,
        timeout: _probeTimeout,
      );
      socket.destroy();
      return true;
    } on SocketException {
      return false;
    } on Object {
      return false;
    }
  }

  @override
  Future<bool> get hasInternetAccess => _connection.hasInternetAccess;

  @override
  Stream<bool> get onConnectivityChanged => _connection.onStatusChange
      .map((status) => status == InternetStatus.connected)
      .distinct()
      .asBroadcastStream();
}
