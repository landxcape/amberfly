class AppConfig {
  const AppConfig._();

  static const Duration connectTimeout = Duration(seconds: 20);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 20);
  static const Duration probeTimeout = Duration(seconds: 6);
}
