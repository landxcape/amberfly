import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/features/connection/domain/entities/connection_entity.dart';
import 'package:amberfly/features/connection/domain/usecases/disconnect_connection_usecase.dart';
import 'package:amberfly/features/connection/domain/usecases/get_connection_usecase.dart';
import 'package:amberfly/features/connection/domain/usecases/probe_and_save_connection_usecase.dart';
import 'package:amberfly/features/connection/presentation/bloc/connection_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetConnectionUseCase extends Mock implements GetConnectionUseCase {}

class _MockProbeAndSaveConnectionUseCase extends Mock implements ProbeAndSaveConnectionUseCase {}

class _MockDisconnectConnectionUseCase extends Mock implements DisconnectConnectionUseCase {}

void main() {
  late _MockGetConnectionUseCase getConnectionUseCase;
  late _MockProbeAndSaveConnectionUseCase probeAndSaveConnectionUseCase;
  late _MockDisconnectConnectionUseCase disconnectConnectionUseCase;

  const connectedEntity = ConnectionEntity(
    serverUrl: 'https://firefly.example.com',
    isConnected: true,
    hasToken: true,
    serverVersion: '6.7.8',
    apiVersion: '6.7.8',
  );

  setUp(() {
    getConnectionUseCase = _MockGetConnectionUseCase();
    probeAndSaveConnectionUseCase = _MockProbeAndSaveConnectionUseCase();
    disconnectConnectionUseCase = _MockDisconnectConnectionUseCase();
  });

  ConnectionBloc buildBloc() {
    return ConnectionBloc(
      getConnectionUseCase,
      probeAndSaveConnectionUseCase,
      disconnectConnectionUseCase,
    );
  }

  group('ConnectionBloc', () {
    blocTest<ConnectionBloc, ConnectionState>(
      'emits [loading, loaded] when started succeeds',
      build: () {
        when(() => getConnectionUseCase()).thenAnswer(
          (_) async => const Right(connectedEntity),
        );
        return buildBloc();
      },
      act: (bloc) => bloc.add(const ConnectionEvent.started()),
      expect: () => const [
        ConnectionState.loading(),
        ConnectionState.loaded(connectedEntity),
      ],
      verify: (_) {
        verify(() => getConnectionUseCase()).called(1);
      },
    );

    blocTest<ConnectionBloc, ConnectionState>(
      'emits [loading, error] when started fails',
      build: () {
        when(() => getConnectionUseCase()).thenAnswer(
          (_) async => const Left(AppError.storage('Failed to read credentials')),
        );
        return buildBloc();
      },
      act: (bloc) => bloc.add(const ConnectionEvent.started()),
      expect: () => const [
        ConnectionState.loading(),
        ConnectionState.error(
          error: AppError.storage('Failed to read credentials'),
        ),
      ],
    );

    blocTest<ConnectionBloc, ConnectionState>(
      'emits [loading, connected] when probeAndSaveSubmitted succeeds',
      build: () {
        when(
          () => probeAndSaveConnectionUseCase(
            serverUrl: 'https://firefly.example.com',
            token: 'secret-pat',
            allowInsecureHttp: false,
          ),
        ).thenAnswer((_) async => const Right(connectedEntity));
        return buildBloc();
      },
      act: (bloc) => bloc.add(
        const ConnectionEvent.probeAndSaveSubmitted(
          serverUrl: 'https://firefly.example.com',
          token: 'secret-pat',
          allowInsecureHttp: false,
        ),
      ),
      expect: () => const [
        ConnectionState.loading(),
        ConnectionState.connected(connectedEntity),
      ],
    );

    blocTest<ConnectionBloc, ConnectionState>(
      'emits [loading, error] when probeAndSaveSubmitted fails with typed AppError',
      build: () {
        when(
          () => probeAndSaveConnectionUseCase(
            serverUrl: 'http://192.168.1.10',
            token: 'secret-pat',
            allowInsecureHttp: false,
          ),
        ).thenAnswer(
          (_) async => const Left(
            AppError.insecureHttp('HTTPS is required unless LAN HTTP is enabled.'),
          ),
        );
        return buildBloc();
      },
      act: (bloc) => bloc.add(
        const ConnectionEvent.probeAndSaveSubmitted(
          serverUrl: 'http://192.168.1.10',
          token: 'secret-pat',
          allowInsecureHttp: false,
        ),
      ),
      expect: () => const [
        ConnectionState.loading(),
        ConnectionState.error(
          error: AppError.insecureHttp('HTTPS is required unless LAN HTTP is enabled.'),
        ),
      ],
    );

    blocTest<ConnectionBloc, ConnectionState>(
      'emits [loading, disconnected] when disconnectRequested succeeds',
      build: () {
        when(() => disconnectConnectionUseCase()).thenAnswer(
          (_) async => const Right(unit),
        );
        return buildBloc();
      },
      seed: () => const ConnectionState.loaded(connectedEntity),
      act: (bloc) => bloc.add(const ConnectionEvent.disconnectRequested()),
      expect: () => const [
        ConnectionState.loading(currentConnection: connectedEntity),
        ConnectionState.disconnected(ConnectionEntity()),
      ],
      verify: (_) {
        verify(() => disconnectConnectionUseCase()).called(1);
      },
    );

    blocTest<ConnectionBloc, ConnectionState>(
      'emits [loaded] with lastConnection when errorCleared is dispatched',
      build: buildBloc,
      seed: () => const ConnectionState.error(
        error: AppError.network('Connection timed out.'),
        lastConnection: connectedEntity,
      ),
      act: (bloc) => bloc.add(const ConnectionEvent.errorCleared()),
      expect: () => const [
        ConnectionState.loaded(connectedEntity),
      ],
    );

    blocTest<ConnectionBloc, ConnectionState>(
      'hydrates allowInsecureHttp when started loads a saved server URL',
      build: () {
        when(() => getConnectionUseCase()).thenAnswer(
          (_) async => const Right(
            ConnectionEntity(
              serverUrl: 'http://192.168.1.20',
              allowInsecureHttp: true,
              isConnected: true,
            ),
          ),
        );
        return buildBloc();
      },
      act: (bloc) => bloc.add(const ConnectionEvent.started()),
      expect: () => const [
        ConnectionState.loading(),
        ConnectionState.loaded(
          ConnectionEntity(
            serverUrl: 'http://192.168.1.20',
            allowInsecureHttp: true,
            isConnected: true,
          ),
          allowInsecureHttp: true,
        ),
      ],
    );

    blocTest<ConnectionBloc, ConnectionState>(
      'validates URL and clears urlError on change',
      build: buildBloc,
      act: (bloc) => bloc
        ..add(const ConnectionEvent.urlValidated('   '))
        ..add(const ConnectionEvent.urlValidated('not-a-url'))
        ..add(const ConnectionEvent.urlValidated('http://192.168.1.10'))
        ..add(const ConnectionEvent.urlChanged()),
      expect: () => const [
        ConnectionState.initial(urlError: ConnectionFieldError.required),
        ConnectionState.initial(urlError: ConnectionFieldError.invalidUrl),
        ConnectionState.initial(urlError: ConnectionFieldError.httpsRequired),
        ConnectionState.initial(),
      ],
    );

    blocTest<ConnectionBloc, ConnectionState>(
      're-validates non-empty URL when allowInsecureHttp is toggled',
      build: buildBloc,
      act: (bloc) => bloc
        ..add(const ConnectionEvent.urlValidated('http://192.168.1.10'))
        ..add(
          const ConnectionEvent.insecureHttpToggled(
            allowInsecureHttp: true,
            serverUrl: 'http://192.168.1.10',
          ),
        )
        ..add(
          const ConnectionEvent.insecureHttpToggled(
            allowInsecureHttp: false,
            serverUrl: 'http://192.168.1.10',
          ),
        ),
      expect: () => const [
        ConnectionState.initial(urlError: ConnectionFieldError.httpsRequired),
        ConnectionState.initial(allowInsecureHttp: true),
        ConnectionState.initial(urlError: ConnectionFieldError.httpsRequired),
      ],
    );

    blocTest<ConnectionBloc, ConnectionState>(
      'toggles obscureToken and validates/clears token error',
      build: buildBloc,
      act: (bloc) => bloc
        ..add(const ConnectionEvent.obscureTokenToggled())
        ..add(const ConnectionEvent.tokenValidated('  '))
        ..add(const ConnectionEvent.tokenChanged()),
      expect: () => const [
        ConnectionState.initial(obscureToken: false),
        ConnectionState.initial(
          obscureToken: false,
          tokenError: ConnectionFieldError.required,
        ),
        ConnectionState.initial(obscureToken: false),
      ],
    );

    blocTest<ConnectionBloc, ConnectionState>(
      'submitRequested blocks invalid input without calling probe usecase',
      build: buildBloc,
      act: (bloc) => bloc.add(
        const ConnectionEvent.submitRequested(serverUrl: '', token: ''),
      ),
      expect: () => const [
        ConnectionState.initial(
          urlError: ConnectionFieldError.required,
          tokenError: ConnectionFieldError.required,
        ),
      ],
      verify: (_) {
        verifyNever(
          () => probeAndSaveConnectionUseCase(
            serverUrl: any(named: 'serverUrl'),
            token: any(named: 'token'),
            allowInsecureHttp: any(named: 'allowInsecureHttp'),
          ),
        );
      },
    );

    blocTest<ConnectionBloc, ConnectionState>(
      'submitRequested trims fields and preserves allowInsecureHttp during probe',
      build: () {
        when(
          () => probeAndSaveConnectionUseCase(
            serverUrl: 'http://192.168.1.10',
            token: 'pat-123',
            allowInsecureHttp: true,
          ),
        ).thenAnswer(
          (_) async => const Right(
            ConnectionEntity(
              serverUrl: 'http://192.168.1.10',
              allowInsecureHttp: true,
              isConnected: true,
              hasToken: true,
            ),
          ),
        );
        return buildBloc();
      },
      seed: () => const ConnectionState.initial(allowInsecureHttp: true),
      act: (bloc) => bloc.add(
        const ConnectionEvent.submitRequested(
          serverUrl: '  http://192.168.1.10  ',
          token: '  pat-123  ',
        ),
      ),
      expect: () => const [
        ConnectionState.loading(allowInsecureHttp: true),
        ConnectionState.connected(
          ConnectionEntity(
            serverUrl: 'http://192.168.1.10',
            allowInsecureHttp: true,
            isConnected: true,
            hasToken: true,
          ),
          allowInsecureHttp: true,
        ),
      ],
    );
  });
}
