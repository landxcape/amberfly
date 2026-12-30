import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/features/settings/domain/entities/app_update_info.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

abstract interface class AppUpdateRemoteDataSource {
  Future<AppUpdateInfo> checkLatestRelease();
  Future<void> openExternalUrl(String url);
  Future<String> getInstalledVersion();
}

/// Uses an isolated [Dio] client so Firefly III credentials and headers are
/// never sent to GitHub.
class AppUpdateRemoteDataSourceImpl implements AppUpdateRemoteDataSource {
  AppUpdateRemoteDataSourceImpl({
    Dio? dio,
    MethodChannel? systemChannel,
  })  : _dio = dio ??
            Dio(
              BaseOptions(
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 10),
                headers: const <String, String>{
                  'Accept': 'application/vnd.github+json',
                },
              ),
            ),
        _systemChannel = systemChannel ??
            const MethodChannel('np.com.shakyapurna.amberfly/system');

  final Dio _dio;
  final MethodChannel _systemChannel;

  @override
  Future<AppUpdateInfo> checkLatestRelease() async {
    final currentVersion = await getInstalledVersion();
    final response = await _dio.get<Map<String, dynamic>>(
      AppConstants.latestReleaseApiUrl,
    );
    final data = response.data;
    final tagName = data?['tag_name']?.toString() ?? '';
    final htmlUrl = data?['html_url']?.toString();
    if (tagName.isEmpty) {
      throw const FormatException('Missing release tag in GitHub response');
    }
    return AppUpdateInfo.fromRelease(
      currentVersion: currentVersion,
      tagName: tagName,
      htmlUrl: htmlUrl,
    );
  }

  @override
  Future<void> openExternalUrl(String url) async {
    if (!url.startsWith('https://')) {
      throw const FormatException('Only https URLs can be opened');
    }
    await _systemChannel.invokeMethod<bool>('openUrl', <String, String>{
      'url': url,
    });
  }

  @override
  Future<String> getInstalledVersion() async {
    try {
      final version = await _systemChannel.invokeMethod<String>('getAppVersion');
      if (version != null && version.trim().isNotEmpty) {
        return version.trim();
      }
    } on PlatformException {
      // Fall back to the compiled constant outside Android or in unit tests.
    } on MissingPluginException {
      // Fall back to the compiled constant outside Android or in unit tests.
    }
    return AppConstants.appVersion;
  }
}
