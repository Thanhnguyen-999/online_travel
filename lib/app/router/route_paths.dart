/// Đường dẫn route tập trung — tránh hardcode chuỗi rải rác.
abstract final class RoutePaths {
  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const register = '/register';
  static const passwordReset = '/password-reset';
  static const emailVerification = '/email-verification';
  static const profilePicture = '/profile-picture';
  static const profileSetup = '/profile-setup';
  static const genderSelection = '/gender-selection';

  // 5 tab của shell (theo Figma)
  static const home = '/home';
  static const chat = '/chat';
  static const chatConversation = '/chat/conversation';
  static const schedule = '/schedule';
  static const scheduleAdd = '/schedule/add';
  static const servicePicker = '/schedule/service-picker';
  static const saved = '/saved';
  static const profile = '/profile';

  // Route ngoài shell (mở chồng lên, có nút back)
  static const search = '/search';
  static const estimator = '/estimator';
  static const estimatorResult = '/estimator/result';
  static const settings = '/settings';
  static const filter = '/filter';
  static const activities = '/activities';
  static const language = '/language';
  static const myReviews = '/profile/my-reviews';
  static const coinHistory = '/profile/coins';

  // Điểm đến + con
  static String destination(String id) => '/destination/$id';
  static String booking(String destinationId) =>
      '/destination/$destinationId/booking';

  // Luồng đặt chỗ (reservation)
  static String confirmBooking(String destinationId) =>
      '/booking/confirm?dest=$destinationId';
  static const makePayment = '/booking/payment';
  static const reviewReservation = '/booking/review';
  static const bookingConfirmed = '/booking/confirmed';
  static const chooseDate = '/booking/choose-date';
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
