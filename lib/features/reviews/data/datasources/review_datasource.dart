import '../../domain/models/review.dart';

/// Nguồn review seed (chỉ đọc). Review user tự đăng lưu qua LocalStorage.
abstract interface class ReviewDataSource {
  Future<List<Review>> fetchSeedReviews();
}
