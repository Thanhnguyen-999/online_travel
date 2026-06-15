import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/app_exception.dart';
import '../../../../core/providers/core_providers.dart';
import '../../../auth/presentation/providers/auth_controller.dart';
import '../../../coins/domain/models/coin_transaction.dart';
import '../../../coins/presentation/providers/coin_providers.dart';
import '../../../cost_estimator/presentation/providers/estimator_providers.dart';
import '../../data/datasources/api_review_datasource.dart';
import '../../data/datasources/mock_review_datasource.dart';
import '../../data/datasources/review_datasource.dart';
import '../../data/repositories/review_repository_impl.dart';
import '../../domain/models/review.dart';
import '../../domain/repositories/review_repository.dart';

part 'review_providers.g.dart';

@Riverpod(keepAlive: true)
ReviewDataSource reviewDataSource(Ref ref) => AppConfig.useMockData
    ? MockReviewDataSource()
    : ApiReviewDataSource(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
ReviewRepository reviewRepository(Ref ref) => ReviewRepositoryImpl(
      ref.watch(reviewDataSourceProvider),
      ref.watch(localStorageProvider),
    );

@riverpod
Future<List<Review>> destinationReviews(Ref ref, String destinationId) =>
    ref.watch(reviewRepositoryProvider).getByDestination(destinationId);

@riverpod
Future<List<Review>> myReviews(Ref ref) async {
  final user = await ref.watch(authControllerProvider.future);
  if (user == null) return [];
  return ref.watch(reviewRepositoryProvider).getByUser(user.id);
}

/// Review của user hiện tại cho một điểm đến (null = chưa đánh giá).
@riverpod
Future<Review?> myReviewForDestination(Ref ref, String destinationId) async {
  final user = await ref.watch(authControllerProvider.future);
  if (user == null) return null;
  return ref
      .watch(reviewRepositoryProvider)
      .findUserReview(user.id, destinationId);
}

/// Gửi review: dedupe (1 review/user/điểm đến), chỉ review MỚI được cộng xu.
@riverpod
class SubmitReviewController extends _$SubmitReviewController {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  /// Trả về số xu được cộng (0 nếu là sửa review cũ).
  Future<int> submit({
    required String destinationId,
    required int rating,
    required String comment,
  }) async {
    state = const AsyncLoading();
    var coins = 0;
    final result = await AsyncValue.guard<void>(() async {
      final user = ref.read(currentUserProvider);
      if (user == null) {
        throw const AuthException(AppStrings.loginRequired);
      }
      final config = await ref.read(pricingConfigProvider.future);
      final outcome = await ref.read(reviewRepositoryProvider).submit(
            destinationId: destinationId,
            user: user,
            rating: rating,
            comment: comment,
            coinsPerReview: config.coinsPerReview,
          );
      if (outcome.isNew) {
        coins = config.coinsPerReview;
        await ref.read(coinRepositoryProvider).add(
              userId: user.id,
              amount: coins,
              reason: CoinReason.reviewPosted,
              relatedReviewId: outcome.review.id,
            );
      }
    });
    state = result;
    if (result.hasError) {
      throw result.error!;
    }
    // Làm mới mọi dữ liệu phụ thuộc (danh sách review, số dư xu...).
    ref.invalidate(destinationReviewsProvider);
    ref.invalidate(myReviewsProvider);
    ref.invalidate(myReviewForDestinationProvider);
    ref.invalidate(coinBalanceProvider);
    ref.invalidate(coinHistoryProvider);
    return coins;
  }
}
