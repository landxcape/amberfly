import 'package:amberfly/core/constants/storage_keys.dart';
import 'package:amberfly/core/network/interceptors/auth_interceptor.dart';
import 'package:amberfly/core/storage/secure_storage.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/core/utils/url_validator.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockSecureStorage extends Mock implements SecureStorage {}

void main() {
  group('MoneyUtils', () {
    test('parseToMinor handles decimals without floating point drift', () {
      expect(MoneyUtils.parseToMinor('123.45', decimalPlaces: 2), 12345);
      expect(MoneyUtils.parseToMinor('19.99', decimalPlaces: 2), 1999);
      expect(MoneyUtils.parseToMinor('-10.5', decimalPlaces: 2), -1050);
      expect(MoneyUtils.parseToMinor('1,234.567', decimalPlaces: 2), 123457);
      expect(MoneyUtils.parseToMinor('500', decimalPlaces: 0), 500);
      expect(MoneyUtils.parseToMinor('abc', decimalPlaces: 2), isNull);
    });

    test('toApiDecimalString formats exact decimal strings', () {
      expect(MoneyUtils.toApiDecimalString(12345, decimalPlaces: 2), '123.45');
      expect(MoneyUtils.toApiDecimalString(-50, decimalPlaces: 2), '-0.50');
      expect(MoneyUtils.toApiDecimalString(1000, decimalPlaces: 0), '1000');
    });

    test('format and formatTransaction produce expected output', () {
      expect(
        MoneyUtils.format(
          123456,
          currencyCode: 'NPR',
          currencySymbol: 'Rs',
          decimalPlaces: 2,
        ),
        'Rs 1,234.56',
      );
      expect(
        MoneyUtils.formatTransaction(
          5000,
          type: 'deposit',
          currencyCode: 'USD',
          currencySymbol: r'$',
          decimalPlaces: 2,
        ),
        r'+$ 50.00',
      );
      expect(
        MoneyUtils.formatTransaction(
          5000,
          type: 'withdrawal',
          currencyCode: 'USD',
          currencySymbol: r'$',
          decimalPlaces: 2,
        ),
        r'-$ 50.00',
      );
    });
  });

  group('UrlValidator', () {
    test('normalizes server URLs to /api/v1 without duplicate suffixes', () {
      expect(UrlValidator.normalizeApiBaseUrl('https://ff.local/'), 'https://ff.local/api/v1');
      expect(UrlValidator.normalizeApiBaseUrl('https://ff.local/api/v1/'), 'https://ff.local/api/v1');
      expect(UrlValidator.normalizeApiBaseUrl('https://host.tld/firefly/'), 'https://host.tld/firefly/api/v1');
      expect(UrlValidator.isInsecureHttp('http://192.168.1.5'), isTrue);
      expect(UrlValidator.isInsecureHttp('https://ff.local'), isFalse);
      expect(UrlValidator.isValidServerUrl('ftp://bad'), isFalse);
    });
  });

  group('AuthInterceptor', () {
    late _MockSecureStorage storage;
    late AuthInterceptor interceptor;

    setUp(() {
      storage = _MockSecureStorage();
      interceptor = AuthInterceptor(storage);
    });

    test('rejects http:// when allowInsecureHttp is false', () async {
      when(() => storage.read(StorageKeys.serverUrl)).thenAnswer((_) async => 'http://192.168.1.10');
      when(() => storage.read(StorageKeys.personalAccessToken)).thenAnswer((_) async => 'pat-123');
      when(() => storage.read(StorageKeys.allowInsecureHttp)).thenAnswer((_) async => 'false');

      DioException? rejected;
      final options = RequestOptions(path: '/about');
      final handler = _FakeRequestInterceptorHandler(onReject: (e) => rejected = e);
      await interceptor.onRequest(options, handler);

      expect(rejected, isNotNull);
      expect(rejected!.error, isA<InsecureHttpException>());
    });

    test('attaches dynamic baseUrl, Accept, and Bearer headers for https://', () async {
      when(() => storage.read(StorageKeys.serverUrl)).thenAnswer((_) async => 'https://firefly.example.com/');
      when(() => storage.read(StorageKeys.personalAccessToken)).thenAnswer((_) async => 'secret-pat');
      when(() => storage.read(StorageKeys.allowInsecureHttp)).thenAnswer((_) async => 'false');

      final options = RequestOptions(path: '/about');
      final handler = _FakeRequestInterceptorHandler();
      await interceptor.onRequest(options, handler);

      expect(options.baseUrl, 'https://firefly.example.com/api/v1');
      expect(options.headers['Accept'], 'application/vnd.api+json');
      expect(options.headers['Authorization'], 'Bearer secret-pat');
      expect(handler.continued, isTrue);
    });
  });
}

class _FakeRequestInterceptorHandler extends RequestInterceptorHandler {
  _FakeRequestInterceptorHandler({this.onReject});

  final void Function(DioException)? onReject;
  bool continued = false;

  @override
  void next(RequestOptions requestOptions) {
    continued = true;
  }

  @override
  void reject(DioException error, [bool callFollowingErrorInterceptor = false]) {
    onReject?.call(error);
  }
}
