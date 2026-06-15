import '../../../../core/storage/local_storage.dart';
import '../../../auth/domain/models/user.dart';
import '../../domain/models/review.dart';
import '../../domain/repositories/review_repository.dart';
import '../datasources/review_datasource.dart';

/// Đọc = seed (asset/API) + review user đăng (LocalStorage).
/// Review local có id cố định theo (user, điểm đến) → sửa là ghi đè.
class ReviewRepositoryImpl implements ReviewRepository {
  ReviewRepositoryImpl(this._dataSource, this._storage);

  final ReviewDataSource _dataSource;
  final LocalStorage _storage;

  static String _localId(String userId, String destinationId) =>
      'local-$userId-$destinationId';

  List<Review> _localReviews() => _storage
      .getJsonList(StorageKeys.localReviews)
      .map(Review.fromJson)
      .toList();

  Future<List<Review>> _merged() async {
    final locals = _localReviews();
    final localKeys =
        locals.map((r) => '${r.userId}|${r.destinationId}').toSet();
    final seed = await _dataSource.fetchSeedReviews();
    return [
      ...locals,
      ...seed.where(
        (r) => !localKeys.contains('${r.userId}|${r.destinationId}'),
      ),
    ];
  }

  @override
  Future<List<Review>> getByDestination(String destinationId) async {
    final all = await _merged();
    return all.where((r) => r.destinationId == destinationId).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<List<Review>> getByUser(String userId) async {
    final all = await _merged();
    return all.where((r) => r.userId == userId).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<Review?> findUserReview(String userId, String destinationId) async {
    final all = await _merged();
    return all
        .where((r) => r.userId == userId && r.destinationId == destinationId)
        .firstOrNull;
  }

  @override
  Future<({Review review, bool isNew})> submit({
    required String destinationId,
    required User user,
    required int rating,
    required String comment,
    required int coinsPerReview,
  }) async {
    final existing = await findUserReview(user.id, destinationId);
    final isNew = existing == null;

    final review = Review(
      id: _localId(user.id, destinationId),
      destinationId: destinationId,
      userId: user.id,
      userName: user.displayName,
      userAvatarUrl: user.avatarUrl,
      rating: rating,
      comment: comment,
      createdAt: DateTime.now(),
      coinsAwarded: isNew ? coinsPerReview : (existing.coinsAwarded),
    );

    final locals = _storage.getJsonList(StorageKeys.localReviews)
      ..removeWhere((r) => r['id'] == review.id);
    locals.add(review.toJson());
    await _storage.setJsonList(StorageKeys.localReviews, locals);

    return (review: review, isNew: isNew);
  }
}
