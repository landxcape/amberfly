import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/utils/url_validator.dart';
import 'package:amberfly/features/connection/domain/entities/connection_entity.dart';
import 'package:amberfly/features/connection/domain/usecases/disconnect_connection_usecase.dart';
import 'package:amberfly/features/connection/domain/usecases/get_connection_usecase.dart';
import 'package:amberfly/features/connection/domain/usecases/probe_and_save_connection_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'connection_event.dart';
part 'connection_state.dart';
part 'connection_bloc.freezed.dart';

class ConnectionBloc extends Bloc<ConnectionEvent, ConnectionState> {
  ConnectionBloc(
    this._getConnectionUseCase,
    this._probeAndSaveConnectionUseCase,
    this._disconnectConnectionUseCase,
  ) : super(const ConnectionInitial()) {
    on<ConnectionStarted>(_onStarted);
    on<ConnectionProbeAndSaveSubmitted>(_onProbeAndSaveSubmitted);
    on<ConnectionSubmitRequested>(_onSubmitRequested);
    on<ConnectionUrlChanged>(_onUrlChanged);
    on<ConnectionUrlValidated>(_onUrlValidated);
    on<ConnectionTokenChanged>(_onTokenChanged);
    on<ConnectionTokenValidated>(_onTokenValidated);
    on<ConnectionObscureTokenToggled>(_onObscureTokenToggled);
    on<ConnectionInsecureHttpToggled>(_onInsecureHttpToggled);
    on<ConnectionDisconnectRequested>(_onDisconnectRequested);
    on<ConnectionErrorCleared>(_onErrorCleared);
  }

  final GetConnectionUseCase _getConnectionUseCase;
  final ProbeAndSaveConnectionUseCase _probeAndSaveConnectionUseCase;
  final DisconnectConnectionUseCase _disconnectConnectionUseCase;

  ConnectionEntity? get _currentEntity => switch (state) {
        ConnectionLoading(:final currentConnection) => currentConnection,
        ConnectionLoaded(:final connection) => connection,
        ConnectionConnected(:final connection) => connection,
        ConnectionDisconnected(:final connection) => connection,
        ConnectionError(:final lastConnection) => lastConnection,
        ConnectionInitial() => null,
      };

  static ConnectionFieldError? _validateUrl(
    String raw, {
    required bool allowInsecureHttp,
  }) {
    final value = raw.trim();
    if (value.isEmpty) return ConnectionFieldError.required;
    if (!UrlValidator.isValidServerUrl(value)) return ConnectionFieldError.invalidUrl;
    if (UrlValidator.isInsecureHttp(value) && !allowInsecureHttp) {
      return ConnectionFieldError.httpsRequired;
    }
    return null;
  }

  static ConnectionFieldError? _validateToken(String raw) =>
      raw.trim().isEmpty ? ConnectionFieldError.required : null;

  ConnectionState _copyForm({
    bool? allowInsecureHttp,
    bool? obscureToken,
    required ConnectionFieldError? urlError,
    required ConnectionFieldError? tokenError,
  }) {
    final nextAllowInsecure = allowInsecureHttp ?? state.allowInsecureHttp;
    final nextObscureToken = obscureToken ?? state.obscureToken;
    return switch (state) {
      ConnectionInitial() => ConnectionInitial(
          allowInsecureHttp: nextAllowInsecure,
          obscureToken: nextObscureToken,
          urlError: urlError,
          tokenError: tokenError,
        ),
      ConnectionLoading(:final currentConnection) => ConnectionLoading(
          currentConnection: currentConnection,
          allowInsecureHttp: nextAllowInsecure,
          obscureToken: nextObscureToken,
          urlError: urlError,
          tokenError: tokenError,
        ),
      ConnectionLoaded(:final connection) => ConnectionLoaded(
          connection,
          allowInsecureHttp: nextAllowInsecure,
          obscureToken: nextObscureToken,
          urlError: urlError,
          tokenError: tokenError,
        ),
      ConnectionConnected(:final connection) => ConnectionConnected(
          connection,
          allowInsecureHttp: nextAllowInsecure,
          obscureToken: nextObscureToken,
          urlError: urlError,
          tokenError: tokenError,
        ),
      ConnectionDisconnected(:final connection) => ConnectionDisconnected(
          connection,
          allowInsecureHttp: nextAllowInsecure,
          obscureToken: nextObscureToken,
          urlError: urlError,
          tokenError: tokenError,
        ),
      ConnectionError(:final error, :final lastConnection) => ConnectionError(
          error: error,
          lastConnection: lastConnection,
          allowInsecureHttp: nextAllowInsecure,
          obscureToken: nextObscureToken,
          urlError: urlError,
          tokenError: tokenError,
        ),
    };
  }

  Future<void> _onStarted(
    ConnectionStarted event,
    Emitter<ConnectionState> emit,
  ) async {
    final previous = _currentEntity;
    emit(
      ConnectionLoading(
        currentConnection: previous,
        allowInsecureHttp: state.allowInsecureHttp,
        obscureToken: state.obscureToken,
        urlError: state.urlError,
        tokenError: state.tokenError,
      ),
    );
    final result = await _getConnectionUseCase();
    result.fold(
      (error) => emit(
        ConnectionError(
          error: error,
          lastConnection: previous,
          allowInsecureHttp: state.allowInsecureHttp,
          obscureToken: state.obscureToken,
          urlError: state.urlError,
          tokenError: state.tokenError,
        ),
      ),
      (connection) {
        final hasServerUrl = connection.serverUrl != null && connection.serverUrl!.isNotEmpty;
        emit(
          ConnectionLoaded(
            connection,
            allowInsecureHttp: hasServerUrl ? connection.allowInsecureHttp : state.allowInsecureHttp,
            obscureToken: state.obscureToken,
            urlError: state.urlError,
            tokenError: state.tokenError,
          ),
        );
      },
    );
  }

  Future<void> _probeAndSave({
    required String serverUrl,
    required String token,
    required bool allowInsecureHttp,
    required Emitter<ConnectionState> emit,
  }) async {
    final previous = _currentEntity;
    final obscureToken = state.obscureToken;
    emit(
      ConnectionLoading(
        currentConnection: previous,
        allowInsecureHttp: allowInsecureHttp,
        obscureToken: obscureToken,
      ),
    );

    final result = await _probeAndSaveConnectionUseCase(
      serverUrl: serverUrl,
      token: token,
      allowInsecureHttp: allowInsecureHttp,
    );

    result.fold(
      (error) => emit(
        ConnectionError(
          error: error,
          lastConnection: previous,
          allowInsecureHttp: allowInsecureHttp,
          obscureToken: obscureToken,
        ),
      ),
      (connection) => emit(
        ConnectionConnected(
          connection,
          allowInsecureHttp: connection.allowInsecureHttp,
          obscureToken: obscureToken,
        ),
      ),
    );
  }

  Future<void> _onProbeAndSaveSubmitted(
    ConnectionProbeAndSaveSubmitted event,
    Emitter<ConnectionState> emit,
  ) =>
      _probeAndSave(
        serverUrl: event.serverUrl,
        token: event.token,
        allowInsecureHttp: event.allowInsecureHttp,
        emit: emit,
      );

  Future<void> _onSubmitRequested(
    ConnectionSubmitRequested event,
    Emitter<ConnectionState> emit,
  ) async {
    final urlError = _validateUrl(
      event.serverUrl,
      allowInsecureHttp: state.allowInsecureHttp,
    );
    final tokenError = _validateToken(event.token);
    if (urlError != null || tokenError != null) {
      emit(_copyForm(urlError: urlError, tokenError: tokenError));
      return;
    }

    await _probeAndSave(
      serverUrl: event.serverUrl.trim(),
      token: event.token.trim(),
      allowInsecureHttp: state.allowInsecureHttp,
      emit: emit,
    );
  }

  void _onUrlChanged(
    ConnectionUrlChanged event,
    Emitter<ConnectionState> emit,
  ) {
    if (state.urlError != null) {
      emit(_copyForm(urlError: null, tokenError: state.tokenError));
    }
  }

  void _onUrlValidated(
    ConnectionUrlValidated event,
    Emitter<ConnectionState> emit,
  ) {
    final urlError = _validateUrl(
      event.serverUrl,
      allowInsecureHttp: state.allowInsecureHttp,
    );
    if (urlError != state.urlError) {
      emit(_copyForm(urlError: urlError, tokenError: state.tokenError));
    }
  }

  void _onTokenChanged(
    ConnectionTokenChanged event,
    Emitter<ConnectionState> emit,
  ) {
    if (state.tokenError != null) {
      emit(_copyForm(urlError: state.urlError, tokenError: null));
    }
  }

  void _onTokenValidated(
    ConnectionTokenValidated event,
    Emitter<ConnectionState> emit,
  ) {
    final tokenError = _validateToken(event.token);
    if (tokenError != state.tokenError) {
      emit(_copyForm(urlError: state.urlError, tokenError: tokenError));
    }
  }

  void _onObscureTokenToggled(
    ConnectionObscureTokenToggled event,
    Emitter<ConnectionState> emit,
  ) {
    emit(
      _copyForm(
        obscureToken: !state.obscureToken,
        urlError: state.urlError,
        tokenError: state.tokenError,
      ),
    );
  }

  void _onInsecureHttpToggled(
    ConnectionInsecureHttpToggled event,
    Emitter<ConnectionState> emit,
  ) {
    final nextUrlError = event.serverUrl.trim().isNotEmpty
        ? _validateUrl(event.serverUrl, allowInsecureHttp: event.allowInsecureHttp)
        : state.urlError;
    emit(
      _copyForm(
        allowInsecureHttp: event.allowInsecureHttp,
        urlError: nextUrlError,
        tokenError: state.tokenError,
      ),
    );
  }

  Future<void> _onDisconnectRequested(
    ConnectionDisconnectRequested event,
    Emitter<ConnectionState> emit,
  ) async {
    final previous = _currentEntity;
    final obscureToken = state.obscureToken;
    emit(
      ConnectionLoading(
        currentConnection: previous,
        allowInsecureHttp: state.allowInsecureHttp,
        obscureToken: obscureToken,
        urlError: state.urlError,
        tokenError: state.tokenError,
      ),
    );

    final result = await _disconnectConnectionUseCase();
    result.fold(
      (error) => emit(
        ConnectionError(
          error: error,
          lastConnection: previous,
          allowInsecureHttp: state.allowInsecureHttp,
          obscureToken: obscureToken,
          urlError: state.urlError,
          tokenError: state.tokenError,
        ),
      ),
      (_) => emit(
        ConnectionDisconnected(
          const ConnectionEntity(),
          obscureToken: obscureToken,
        ),
      ),
    );
  }

  void _onErrorCleared(
    ConnectionErrorCleared event,
    Emitter<ConnectionState> emit,
  ) {
    final previous = _currentEntity;
    if (previous != null) {
      emit(
        ConnectionLoaded(
          previous,
          allowInsecureHttp: state.allowInsecureHttp,
          obscureToken: state.obscureToken,
          urlError: state.urlError,
          tokenError: state.tokenError,
        ),
      );
    } else {
      emit(
        ConnectionInitial(
          allowInsecureHttp: state.allowInsecureHttp,
          obscureToken: state.obscureToken,
          urlError: state.urlError,
          tokenError: state.tokenError,
        ),
      );
    }
  }
}
