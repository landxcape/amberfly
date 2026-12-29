import 'dart:async';
import 'dart:io';

import 'package:amberfly/core/constants/storage_keys.dart';
import 'package:amberfly/core/network/network_info_impl.dart';
import 'package:amberfly/core/storage/secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:mocktail/mocktail.dart';

class MockInternetConnection extends Mock implements InternetConnection {}

class MockSecureStorage extends Mock implements SecureStorage {}

class MockSocket extends Mock implements Socket {}

void main() {
  late MockInternetConnection connection;
  late MockSecureStorage secureStorage;

  setUp(() {
    connection = MockInternetConnection();
    secureStorage = MockSecureStorage();
  });

  test('falls back to hasInternetAccess when secureStorage is absent or URL empty', () async {
    when(() => connection.hasInternetAccess).thenAnswer((_) async => true);

    final withoutStorage = NetworkInfoImpl(connection);
    expect(await withoutStorage.isConnected, isTrue);

    when(() => secureStorage.read(StorageKeys.serverUrl)).thenAnswer((_) async => '  ');
    final withEmptyUrl = NetworkInfoImpl(connection, secureStorage: secureStorage);
    expect(await withEmptyUrl.isConnected, isTrue);

    when(() => secureStorage.read(StorageKeys.serverUrl)).thenAnswer((_) async => 'not-a-url');
    expect(await withEmptyUrl.isConnected, isTrue);
    verify(() => connection.hasInternetAccess).called(3);
  });

  test('probes configured https/http host and port and handles SocketException', () async {
    final socket = MockSocket();
    String? probedHost;
    int? probedPort;

    Future<Socket> okConnector(String host, int port, {Duration? timeout}) async {
      probedHost = host;
      probedPort = port;
      return socket;
    }

    when(() => secureStorage.read(StorageKeys.serverUrl))
        .thenAnswer((_) async => 'https://firefly.local/path');
    final info = NetworkInfoImpl(
      connection,
      secureStorage: secureStorage,
      socketConnector: okConnector,
    );
    expect(await info.isConnected, isTrue);
    expect(probedHost, 'firefly.local');
    expect(probedPort, 443);
    verify(() => socket.destroy()).called(1);

    when(() => secureStorage.read(StorageKeys.serverUrl))
        .thenAnswer((_) async => 'http://192.168.1.5:8080');
    expect(await info.isConnected, isTrue);
    expect(probedHost, '192.168.1.5');
    expect(probedPort, 8080);

    final failingInfo = NetworkInfoImpl(
      connection,
      secureStorage: secureStorage,
      socketConnector: (host, port, {timeout}) async =>
          throw const SocketException('Connection refused'),
    );
    expect(await failingInfo.isConnected, isFalse);
  });

  test('onConnectivityChanged maps status to distinct bool broadcast stream', () async {
    final controller = StreamController<InternetStatus>.broadcast();
    when(() => connection.onStatusChange).thenAnswer((_) => controller.stream);

    final info = NetworkInfoImpl(connection);
    final events = <bool>[];
    final sub = info.onConnectivityChanged.listen(events.add);

    controller
      ..add(InternetStatus.disconnected)
      ..add(InternetStatus.disconnected)
      ..add(InternetStatus.connected)
      ..add(InternetStatus.connected)
      ..add(InternetStatus.disconnected);
    await Future<void>.delayed(Duration.zero);

    expect(events, <bool>[false, true, false]);
    await sub.cancel();
    await controller.close();
  });
}
