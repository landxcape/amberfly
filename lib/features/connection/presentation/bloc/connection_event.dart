part of 'connection_bloc.dart';

@freezed
sealed class ConnectionEvent with _$ConnectionEvent {
  const factory ConnectionEvent.started() = ConnectionStarted;

  const factory ConnectionEvent.probeAndSaveSubmitted({
    required String serverUrl,
    required String token,
    required bool allowInsecureHttp,
  }) = ConnectionProbeAndSaveSubmitted;

  const factory ConnectionEvent.submitRequested({
    required String serverUrl,
    required String token,
  }) = ConnectionSubmitRequested;

  const factory ConnectionEvent.urlChanged() = ConnectionUrlChanged;

  const factory ConnectionEvent.urlValidated(String serverUrl) = ConnectionUrlValidated;

  const factory ConnectionEvent.tokenChanged() = ConnectionTokenChanged;

  const factory ConnectionEvent.tokenValidated(String token) = ConnectionTokenValidated;

  const factory ConnectionEvent.obscureTokenToggled() = ConnectionObscureTokenToggled;

  const factory ConnectionEvent.insecureHttpToggled({
    required bool allowInsecureHttp,
    required String serverUrl,
  }) = ConnectionInsecureHttpToggled;

  const factory ConnectionEvent.disconnectRequested() = ConnectionDisconnectRequested;

  const factory ConnectionEvent.errorCleared() = ConnectionErrorCleared;
}
