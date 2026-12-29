import 'package:amberfly/core/constants/app_constants.dart';

class UrlValidator {
  const UrlValidator._();

  /// Normalizes a user-entered Firefly III instance URL into `<origin>[/subpath]` without trailing slash.
  static String normalizeServerRoot(String raw) {
    var trimmed = raw.trim();
    while (trimmed.endsWith('/')) {
      trimmed = trimmed.substring(0, trimmed.length - 1);
    }
    if (trimmed.endsWith(AppConstants.apiPathPrefix)) {
      trimmed = trimmed.substring(0, trimmed.length - AppConstants.apiPathPrefix.length);
    }
    while (trimmed.endsWith('/')) {
      trimmed = trimmed.substring(0, trimmed.length - 1);
    }
    return trimmed;
  }

  /// Normalizes a user-entered server URL to include `/api/v1` (without trailing slash).
  static String normalizeApiBaseUrl(String raw) {
    final root = normalizeServerRoot(raw);
    if (root.isEmpty) return '';
    return '$root${AppConstants.apiPathPrefix}';
  }

  static bool isInsecureHttp(String url) {
    final uri = Uri.tryParse(url.trim());
    if (uri == null) return false;
    return uri.scheme.toLowerCase() == 'http';
  }

  static bool isValidServerUrl(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return false;
    final uri = Uri.tryParse(trimmed);
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) return false;
    final scheme = uri.scheme.toLowerCase();
    return scheme == 'https' || scheme == 'http';
  }
}
