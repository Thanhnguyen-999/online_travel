import 'package:flutter_test/flutter_test.dart';
import 'package:online_travel/core/storage/local_storage.dart';
import 'package:online_travel/features/auth/domain/models/user.dart';
import 'package:online_travel/features/coins/data/coin_repository.dart';
import 'package:online_travel/features/coins/domain/models/coin_transaction.dart';
import 'package:online_travel/features/reviews/data/datasources/review_datasource.dart';
import 'package:online_travel/features/reviews/data/repositories/review_repository_impl.dart';
import 'package:online_travel/features/reviews/domain/models/review.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeSeedDataSource implements ReviewDataSource {
  _FakeSeedDataSource(this.seed);

  final List<Review> seed;

  @override
  Future<List<Review>> fetchSeedReviews() async => seed;
}

final _user = User(
  id: 'u1',
  email: 'test@travel.vn',
  displayName: 'Người Test',
  createdAt: DateTime(2026),
);

void main() {
  late LocalStorage storage;
  late ReviewRepositoryImpl reviews;
  late CoinRepository coins;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    storage = LocalStorage(await SharedPreferences.getInstance());
    reviews = ReviewRepositoryImpl(_FakeSeedDataSource([]), storage);
    coins = CoinRepository(storage);
  });

  test('review đầu tiên là isNew → được cộng xu đúng 1 lần', () async {
    final first = await reviews.submit(
      destinationId: 'da-lat',
      user: _user,
      rating: 5,
      comment: 'Tuyệt vời!',
      coinsPerReview: 10,
    );
    expect(first.isNew, isTrue);
    expect(first.review.coinsAwarded, 10);

    // Giả lập controller: chỉ cộng xu khi isNew.
    if (first.isNew) {
      await coins.add(
        userId: _user.id,
        amount: 10,
        reason: CoinReason.reviewPosted,
        relatedReviewId: first.review.id,
      );
    }
    expect(await coins.balance(_user.id), 10);

    // Sửa review → không phải isNew → không cộng thêm xu.
    final second = await reviews.submit(
      destinationId: 'da-lat',
      user: _user,
      rating: 4,
      comment: 'Vẫn rất đẹp.',
      coinsPerReview: 10,
    );
    expect(second.isNew, isFalse);
    if (second.isNew) {
      await coins.add(
        userId: _user.id,
        amount: 10,
        reason: CoinReason.reviewPosted,
      );
    }
    expect(await coins.balance(_user.id), 10);

    // Chỉ còn 1 review cho điểm đến, nội dung đã cập nhật.
    final list = await reviews.getByDestination('da-lat');
    expect(list, hasLength(1));
    expect(list.single.rating, 4);
    expect(list.single.comment, 'Vẫn rất đẹp.');
  });

  test('điểm đến khác nhau được tính là review mới', () async {
    final first = await reviews.submit(
      destinationId: 'da-lat',
      user: _user,
      rating: 5,
      comment: 'A',
      coinsPerReview: 10,
    );
    final other = await reviews.submit(
      destinationId: 'sa-pa',
      user: _user,
      rating: 4,
      comment: 'B',
      coinsPerReview: 10,
    );
    expect(first.isNew, isTrue);
    expect(other.isNew, isTrue);
    expect(await reviews.getByUser(_user.id), hasLength(2));
  });

  test('đã có review seed của user → submit được coi là sửa', () async {
    final seeded = ReviewRepositoryImpl(
      _FakeSeedDataSource([
        Review(
          id: 'rv-seed',
          destinationId: 'da-lat',
          userId: _user.id,
          userName: _user.displayName,
          rating: 3,
          comment: 'Cũ',
          createdAt: DateTime(2026, 1, 1),
          coinsAwarded: 10,
        ),
      ]),
      storage,
    );

    final result = await seeded.submit(
      destinationId: 'da-lat',
      user: _user,
      rating: 5,
      comment: 'Mới',
      coinsPerReview: 10,
    );
    expect(result.isNew, isFalse);

    // Seed bị thay bằng bản local — không nhân đôi.
    final list = await seeded.getByDestination('da-lat');
    expect(list, hasLength(1));
    expect(list.single.comment, 'Mới');
  });

  test('số dư xu = tổng các giao dịch', () async {
    await coins.add(userId: 'u1', amount: 50, reason: CoinReason.signupBonus);
    await coins.add(userId: 'u1', amount: 10, reason: CoinReason.reviewPosted);
    await coins.add(userId: 'u2', amount: 10, reason: CoinReason.reviewPosted);

    expect(await coins.balance('u1'), 60);
    expect(await coins.balance('u2'), 10);
    expect(await coins.getByUser('u1'), hasLength(2));
  });
}
