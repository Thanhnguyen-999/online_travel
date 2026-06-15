import '../../../auth/domain/models/user.dart';
import '../models/review.dart';

abstract interface class ReviewRepository {
  Future<List<Review>> getByDestination(String destinationId);

  Future<List<Review>> getByUser(String userId);

  Future<Review?> findUserReview(String userId, String destinationId);

  /// Lưu review. `isNew` = lần đầu user đánh giá điểm đến này
  /// (caller dựa vào đó để cộng xu — sửa review không được cộng thêm).
  Future<({Review review, bool isNew})> submit({
    required String destinationId,
    required User user,
    required int rating,
    required String comment,
    required int coinsPerReview,
  });
}
