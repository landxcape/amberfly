part of 'connection_bloc.dart';

enum ConnectionFieldError {
  required,
  invalidUrl,
  httpsRequired,
}

@freezed
sealed class ConnectionState with _$ConnectionState {
  const factory ConnectionState.initial({
    @Default(false) bool allowInsecureHttp,
    @Default(true) bool obscureToken,
    ConnectionFieldError? urlError,
    ConnectionFieldError? tokenError,
  }) = ConnectionInitial;

  const factory ConnectionState.loading({
    ConnectionEntity? currentConnection,
    @Default(false) bool allowInsecureHttp,
    @Default(true) bool obscureToken,
    ConnectionFieldError? urlError,
    ConnectionFieldError? tokenError,
  }) = ConnectionLoading;

  const factory ConnectionState.loaded(
    ConnectionEntity connection, {
    @Default(false) bool allowInsecureHttp,
    @Default(true) bool obscureToken,
    ConnectionFieldError? urlError,
    ConnectionFieldError? tokenError,
  }) = ConnectionLoaded;

  const factory ConnectionState.connected(
    ConnectionEntity connection, {
    @Default(false) bool allowInsecureHttp,
    @Default(true) bool obscureToken,
    ConnectionFieldError? urlError,
    ConnectionFieldError? tokenError,
  }) = ConnectionConnected;

  const factory ConnectionState.disconnected(
    ConnectionEntity connection, {
    @Default(false) bool allowInsecureHttp,
    @Default(true) bool obscureToken,
    ConnectionFieldError? urlError,
    ConnectionFieldError? tokenError,
  }) = ConnectionDisconnected;

  const factory ConnectionState.error({
    required AppError error,
    ConnectionEntity? lastConnection,
    @Default(false) bool allowInsecureHttp,
    @Default(true) bool obscureToken,
    ConnectionFieldError? urlError,
    ConnectionFieldError? tokenError,
  }) = ConnectionError;
}
