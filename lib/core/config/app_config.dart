/// Settings chosen at build time with --dart-define.
class AppConfig {
  static const String env =
      String.fromEnvironment('ENV', defaultValue: 'dev');

  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:8080/api/v1',
  );

  static bool get isDev => env == 'dev';
}
