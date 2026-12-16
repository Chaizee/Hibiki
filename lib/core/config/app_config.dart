/// Compile-time configuration for Hibiki v2.
///
/// Override values via `--dart-define`:
/// `flutter run --dart-define=API_BASE_URL=https://api.hibiki.app --dart-define=CLOUD_SYNC_ENABLED=true`
abstract final class AppConfig {
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: '',
  );

  static const bool cloudSyncEnabled = bool.fromEnvironment(
    'CLOUD_SYNC_ENABLED',
    defaultValue: false,
  );

  static const bool otaMlEnabled = bool.fromEnvironment(
    'OTA_ML_ENABLED',
    defaultValue: false,
  );

  static bool get hasRemoteBackend => apiBaseUrl.trim().isNotEmpty;
}
