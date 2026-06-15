import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_async_value_view.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/rating_stars.dart';
import '../providers/review_providers.dart';
import 'review_tile.dart';

/// Danh sách đánh giá của một điểm đến + nút viết/sửa — dùng cho cả tab
/// trong màn chi tiết lẫn màn đánh giá đầy đủ.
class DestinationReviewsView extends ConsumerWidget {
  const DestinationReviewsView({super.key, required this.destinationId});

  final String destinationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reviews = ref.watch(destinationReviewsProvider(destinationId));
    final myReview =
        ref.watch(myReviewForDestinationProvider(destinationId)).value;

    return AppAsyncValueView(
      value: reviews,
      onRetry: () => ref.invalidate(destinationReviewsProvider(destinationId)),
      builder: (items) {
        final average = items.isEmpty
            ? 0.0
            : items.fold<int>(0, (sum, r) => sum + r.rating) / items.length;

        return ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            if (items.isNotEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        average.toStringAsFixed(1),
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RatingStars(rating: average, size: 20),
                          const SizedBox(height: 2),
                          Text(
                            '${items.length} ${AppStrings.reviewsTitle.toLowerCase()}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: AppSpacing.md),
            FilledButton.icon(
              onPressed: () =>
                  context.push(RoutePaths.writeReview(destinationId)),
              icon: const Icon(Icons.rate_review_outlined),
              label: Text(
                myReview == null ? AppStrings.reviewsWrite : 'Sửa đánh giá',
              ),
            ),
            if (myReview != null)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: Text(
                  AppStrings.reviewsEditNote,
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.textSecondary),
                ),
              ),
            const SizedBox(height: AppSpacing.lg),
            if (items.isEmpty)
              const EmptyState(
                icon: Icons.rate_review_outlined,
                message: AppStrings.reviewsEmpty,
              )
            else
              for (final review in items)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: ReviewTile(review: review),
                ),
            const SizedBox(height: AppSpacing.xl),
          ],
        );
      },
    );
  }
}
