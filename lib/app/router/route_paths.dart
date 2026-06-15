/// Đường dẫn route tập trung — tránh hardcode chuỗi rải rác.
abstract final class RoutePaths {
  static const splash = '/splash';
  static const login = '/login';
  static const register = '/register';

  // 4 tab của shell
  static const home = '/home';
  static const search = '/search';
  static const estimator = '/estimator';
  static const estimatorResult = '/estimator/result';
  static const profile = '/profile';
  static const myReviews = '/profile/my-reviews';
  static const coinHistory = '/profile/coins';

  // Điểm đến + con
  static String destination(String id) => '/destination/$id';
  static String service(String destinationId, String serviceId) =>
      '/destination/$destinationId/service/$serviceId';
  static String media(String destinationId) =>
      '/destination/$destinationId/media';
  static String photo(String destinationId, int index) =>
      '/destination/$destinationId/media/photo/$index';
  static String video(String destinationId) =>
      '/destination/$destinationId/media/video';
  static String reviews(String destinationId) =>
      '/destination/$destinationId/reviews';
  static String writeReview(String destinationId) =>
      '/destination/$destinationId/reviews/write';
}
