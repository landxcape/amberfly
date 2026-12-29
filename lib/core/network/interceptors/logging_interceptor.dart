import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

/// Debug-only HTTP logger. Headers are disabled so bearer tokens are never printed.
PrettyDioLogger loggingInterceptor() => PrettyDioLogger(
      requestHeader: false,
      requestBody: false,
      responseBody: false,
      responseHeader: false,
      error: kDebugMode,
      compact: true,
      maxWidth: 90,
      enabled: kDebugMode,
    );
