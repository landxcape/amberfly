import 'package:amberfly/core/constants/app_constants.dart';
import 'package:flutter/foundation.dart';

/// Result of checking GitHub Releases for a newer Amberfly version.
@immutable
class AppUpdateInfo {
  const AppUpdateInfo({
    required this.currentVersion,
    required this.latestVersion,
    required this.releaseUrl,
    required this.hasUpdate,
  });

  final String currentVersion;
  final String latestVersion;
  final String releaseUrl;
  final bool hasUpdate;

  static AppUpdateInfo fromRelease({
    required String currentVersion,
    required String tagName,
    String? htmlUrl,
  }) {
    final normalizedCurrent = normalizeVersion(currentVersion);
    final normalizedLatest = normalizeVersion(tagName);
    final resolvedUrl = (htmlUrl != null && htmlUrl.startsWith('https://'))
        ? htmlUrl
        : AppConstants.releasesPageUrl;
    return AppUpdateInfo(
      currentVersion: normalizedCurrent,
      latestVersion: normalizedLatest,
      releaseUrl: resolvedUrl,
      hasUpdate: isNewerVersion(
        current: normalizedCurrent,
        latest: normalizedLatest,
      ),
    );
  }

  /// Strips optional leading `v` and trailing `+build` / `-prerelease` suffixes.
  static String normalizeVersion(String raw) {
    var value = raw.trim();
    if (value.startsWith('v') || value.startsWith('V')) {
      value = value.substring(1);
    }
    final plusIndex = value.indexOf('+');
    if (plusIndex != -1) {
      value = value.substring(0, plusIndex);
    }
    final dashIndex = value.indexOf('-');
    if (dashIndex != -1) {
      value = value.substring(0, dashIndex);
    }
    return value.trim();
  }

  /// Returns true when [latest] is strictly greater than [current] by numeric semver.
  static bool isNewerVersion({
    required String current,
    required String latest,
  }) {
    final currentParts = _parseParts(normalizeVersion(current));
    final latestParts = _parseParts(normalizeVersion(latest));
    if (currentParts == null || latestParts == null) return false;

    final maxLen = currentParts.length > latestParts.length
        ? currentParts.length
        : latestParts.length;
    for (var i = 0; i < maxLen; i++) {
      final c = i < currentParts.length ? currentParts[i] : 0;
      final l = i < latestParts.length ? latestParts[i] : 0;
      if (l > c) return true;
      if (l < c) return false;
    }
    return false;
  }

  static List<int>? _parseParts(String version) {
    if (version.isEmpty) return null;
    final segments = version.split('.');
    final parsed = <int>[];
    for (final segment in segments) {
      final value = int.tryParse(segment);
      if (value == null || value < 0) return null;
      parsed.add(value);
    }
    return parsed;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppUpdateInfo &&
          other.currentVersion == currentVersion &&
          other.latestVersion == latestVersion &&
          other.releaseUrl == releaseUrl &&
          other.hasUpdate == hasUpdate);

  @override
  int get hashCode =>
      Object.hash(currentVersion, latestVersion, releaseUrl, hasUpdate);
}
