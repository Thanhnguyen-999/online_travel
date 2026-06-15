/// Hằng số nghiệp vụ — giá trị fallback khi config.json không có.
abstract final class AppConstants {
  /// Số xu nhận được khi đăng review mới.
  static const int coinsPerReview = 10;

  /// Số xu thưởng khi đăng ký tài khoản.
  static const int signupBonus = 50;

  /// Độ trễ giả lập mạng cho mock datasource (thấy được loading state).
  static const Duration mockNetworkDelay = Duration(milliseconds: 500);

  /// Số khách mặc định mỗi phòng khách sạn (tính số phòng trong estimator).
  static const int guestsPerRoom = 2;

  /// Khoảng cách tối thiểu (km) để gợi ý máy bay.
  static const int planeMinDistanceKm = 500;

  /// Khoảng giá lọc (VND/người/ngày) cho slider tìm kiếm.
  static const double priceFilterMin = 0;
  static const double priceFilterMax = 3000000;
}
