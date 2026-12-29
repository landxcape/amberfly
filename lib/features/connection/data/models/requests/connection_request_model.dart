class ConnectionRequestModel {
  const ConnectionRequestModel({
    required this.serverUrl,
    required this.token,
    required this.allowInsecureHttp,
  });

  final String serverUrl;
  final String token;
  final bool allowInsecureHttp;
}
