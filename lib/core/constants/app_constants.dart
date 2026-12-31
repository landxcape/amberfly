class AppConstants {
  const AppConstants._();

  static const String appName = 'Amberfly';
  static const String appVersion = 'unknown';
  static const String systemChannelName = 'np.com.shakyapurna.amberfly/system';
  static const String latestReleaseApiUrl =
      'https://api.github.com/repos/landxcape/amberfly/releases/latest';
  static const String releasesPageUrl =
      'https://github.com/landxcape/amberfly/releases/latest';
  static const String playStoreUrl =
      'https://play.google.com/store/apps/details?id=np.com.shakyapurna.amberfly';
  static const String distributionPlay = 'play';
  static const String distributionGithub = 'github';
  static const String apiPathPrefix = '/api/v1';
  static const String acceptHeader = 'application/vnd.api+json';

  static const int defaultPageLimit = 50;
  static const int maxSyncAttempts = 5;
  static const int defaultDecimalPlaces = 2;
  static const String fallbackCurrencyCode = 'USD';
  static const String fallbackCurrencySymbol = r'$';

  static const double designWidth = 375.0;
  static const double designHeight = 812.0;

  static const String backupFormatVersion = '1';
}
