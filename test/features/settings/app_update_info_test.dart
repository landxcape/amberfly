import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/features/settings/domain/entities/app_update_info.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppUpdateInfo.normalizeVersion', () {
    test('strips leading v and build/prerelease suffixes', () {
      expect(AppUpdateInfo.normalizeVersion('v0.3.2'), '0.3.2');
      expect(AppUpdateInfo.normalizeVersion('V1.2.3+45'), '1.2.3');
      expect(AppUpdateInfo.normalizeVersion('0.4.0-rc.1'), '0.4.0');
    });
  });

  group('AppUpdateInfo.isNewerVersion', () {
    test('detects newer major, minor, and patch versions', () {
      expect(AppUpdateInfo.isNewerVersion(current: '0.3.2', latest: '0.3.3'), isTrue);
      expect(AppUpdateInfo.isNewerVersion(current: '0.3.2', latest: 'v0.4.0'), isTrue);
      expect(AppUpdateInfo.isNewerVersion(current: '0.3.2', latest: '1.0.0'), isTrue);
    });

    test('returns false for equal or older versions', () {
      expect(AppUpdateInfo.isNewerVersion(current: '0.3.2', latest: 'v0.3.2'), isFalse);
      expect(AppUpdateInfo.isNewerVersion(current: '0.3.2', latest: '0.3.1'), isFalse);
      expect(AppUpdateInfo.isNewerVersion(current: '0.3.2+5', latest: '0.3.2'), isFalse);
    });

    test('returns false for invalid version strings', () {
      expect(AppUpdateInfo.isNewerVersion(current: '0.3.2', latest: 'latest'), isFalse);
      expect(AppUpdateInfo.isNewerVersion(current: '', latest: '0.4.0'), isFalse);
    });
  });

  group('AppUpdateInfo.fromRelease', () {
    test('falls back to releases page URL for non-https links', () {
      final info = AppUpdateInfo.fromRelease(
        currentVersion: '0.3.2',
        tagName: 'v0.3.3',
        htmlUrl: 'http://insecure.example/release',
      );
      expect(info.hasUpdate, isTrue);
      expect(info.latestVersion, '0.3.3');
      expect(info.releaseUrl, AppConstants.releasesPageUrl);
    });

    test('keeps valid https release URL', () {
      const url = 'https://github.com/landxcape/amberfly/releases/tag/v0.3.3';
      final info = AppUpdateInfo.fromRelease(
        currentVersion: '0.3.2',
        tagName: 'v0.3.3',
        htmlUrl: url,
      );
      expect(info.hasUpdate, isTrue);
      expect(info.releaseUrl, url);
    });
  });
}
