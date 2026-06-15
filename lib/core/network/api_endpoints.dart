/// Endpoint API admin quản trị (tương lai). Mock datasource không dùng file này.
abstract final class ApiEndpoints {
  static const destinations = '/v1/destinations';
  static String destination(String id) => '/v1/destinations/$id';
  static String services(String destinationId) =>
      '/v1/destinations/$destinationId/services';
  static String reviews(String destinationId) =>
      '/v1/destinations/$destinationId/reviews';
  static const submitReview = '/v1/reviews';
  static const login = '/v1/auth/login';
  static const register = '/v1/auth/register';
  static const pricingConfig = '/v1/config/pricing';
}
