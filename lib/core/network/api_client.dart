import 'package:dio/dio.dart';

import '../config/app_config.dart';

/// Phase 6 adds the Firebase token interceptor here.
Dio createApiClient() {
  return Dio(
    BaseOptions(
      baseUrl: AppConfig.apiBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );
}
