import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/app_async_value_view.dart';
import '../../domain/models/review.dart';
import '../providers/review_providers.dart';

/// Ratings and Reviews — bố cục theo Figma "Review screen".
class ReviewsScreen extends ConsumerStatefulWidget {
  const ReviewsScreen({super.key, required this.destinationId});

  final String destinationId;

  @override
  ConsumerState<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends ConsumerState<ReviewsScreen> {
  String _query = '';

  // Các tiêu chí hiển thị + độ lệch so với điểm trung bình (app chưa lưu
  // điểm theo tiêu chí — suy ra từ điểm tổng để khớp bố cục Figma).
  static const _criteria = [
    ('Accuracy', 0.0),
    ('Location', -0.3),
    ('Communication', -0.2),
    ('Cleanliness', 0.0),
    ('Check-in', 0.2),
    ('Value', 0.0),
  ];

  @override
  Widget build(BuildContext context) {
    final reviewsAsync =
        ref.watch(destinationReviewsProvider(widget.destinationId));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Text(
          'Ratings and Reviews',
          style: AppTypography.lato(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: AppAsyncValueView(
        value: reviewsAsync,
        onRetry: () =>
            ref.invalidate(destinationReviewsProvider(widget.destinationId)),
        builder: (reviews) {
          final avg = reviews.isEmpty
              ? 0.0
              : reviews.map((r) => r.rating).reduce((a, b) => a + b) /
                  reviews.length;
          final filtered = _query.isEmpty
              ? reviews
              : reviews
                  .where((r) =>
                      r.comment.toLowerCase().contains(_query) ||
                      r.userName.toLowerCase().contains(_query))
                  .toList();

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              _SearchField(
                onChanged: (v) => setState(() => _query = v.toLowerCase()),
              ),
              const SizedBox(height: AppSpacing.xl),
              Row(
                children: [
                  const Icon(Icons.star_rounded,
                      size: 26, color: AppColors.star),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    avg.toStringAsFixed(2),
                    style: AppTypography.lato(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Text(
                    '${reviews.length} Reviews',
                    style: AppTypography.lato(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              for (final c in _criteria)
                _CriteriaBar(
                  label: c.$1,
                  value: (avg + c.$2).clamp(0, 5).toDouble(),
                ),
              const SizedBox(height: AppSpacing.xl),
              if (filtered.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.xl),
                  child: Text(
                    reviews.isEmpty
                        ? 'Chưa có đánh giá nào.'
                        : 'Không tìm thấy đánh giá phù hợp.',
                    style: AppTypography.lato(color: AppColors.textSecondary),
                  ),
                )
              else
                for (final r in filtered) _ReviewItem(review: r),
            ],
          );
        },
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.onChanged});
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      style: AppTypography.lato(fontSize: 15),
      decoration: InputDecoration(
        isDense: true,
        filled: true,
        fillColor: AppColors.surface,
        hintText: 'Search Reviews',
        hintStyle: AppTypography.lato(
          fontSize: 15,
          color: AppColors.textSecondary,
        ),
        prefixIcon: const Icon(Icons.search_rounded,
            size: 20, color: AppColors.textSecondary),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
    );
  }
}

class _CriteriaBar extends StatelessWidget {
  const _CriteriaBar({required this.label, required this.value});

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: AppTypography.lato(
                fontSize: 15,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: value / 5,
                minHeight: 4,
                backgroundColor: AppColors.divider,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          SizedBox(
            width: 32,
            child: Text(
              value.toStringAsFixed(1),
              textAlign: TextAlign.right,
              style: AppTypography.lato(
                fontSize: 15,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewItem extends StatelessWidget {
  const _ReviewItem({required this.review});
  final Review review;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.primaryLight,
                foregroundImage: review.userAvatarUrl != null
                    ? NetworkImage(review.userAvatarUrl!)
                    : null,
                child: Text(
                  review.userName.isEmpty
                      ? '?'
                      : review.userName.characters.first.toUpperCase(),
                  style: AppTypography.lato(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    review.userName,
                    style: AppTypography.lato(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    DateFormatter.relative(review.createdAt),
                    style: AppTypography.lato(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            review.comment,
            style: AppTypography.lato(
              fontSize: 14,
              height: 1.5,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
