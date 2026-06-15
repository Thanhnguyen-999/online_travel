/// Cấu hình toàn cục của ứng dụng.
///
/// `useMockData` mặc định true (chưa có backend). Khi API admin sẵn sàng,
/// build với `--dart-define=USE_MOCK=false` để chuyển sang `Api*DataSource`.
abstract final class AppConfig {
  static const bool useMockData = bool.fromEnvironment(
    'USE_MOCK',
    defaultValue: true,
  );

  /// Base URL API admin quản trị (dùng khi useMockData = false).
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.example.com',
  );
}
