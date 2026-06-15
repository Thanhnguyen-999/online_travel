import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/rating_stars.dart';
import '../../../destinations/presentation/providers/destination_providers.dart';
import '../providers/review_providers.dart';

class WriteReviewScreen extends ConsumerStatefulWidget {
  const WriteReviewScreen({super.key, required this.destinationId});

  final String destinationId;

  @override
  ConsumerState<WriteReviewScreen> createState() => _WriteReviewScreenState();
}

class _WriteReviewScreenState extends ConsumerState<WriteReviewScreen> {
  final _commentController = TextEditingController();
  int _rating = 0;
  bool _prefilled = false;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final messenger = ScaffoldMessenger.of(context);
    if (_rating == 0) {
      messenger.showSnackBar(
        const SnackBar(content: Text(AppStrings.reviewsRatingRequired)),
      );
      return;
    }
    if (_commentController.text.trim().isEmpty) {
      messenger.showSnackBar(
        const SnackBar(content: Text(AppStrings.reviewsCommentRequired)),
      );
      return;
    }
    try {
      final coins =
          await ref.read(submitReviewControllerProvider.notifier).submit(
                destinationId: widget.destinationId,
                rating: _rating,
                comment: _commentController.text.trim(),
              );
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            coins > 0
                ? AppStrings.reviewsThanks(coins)
                : AppStrings.reviewsUpdated,
          ),
        ),
      );
      context.pop();
    } catch (error) {
      if (!mounted) return;
      messenger.showSnackBar(SnackBar(content: Text(error.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    final destinationName = ref
            .watch(destinationProvider(widget.destinationId))
            .value
            ?.name ??
        '';
    final myReview =
        ref.watch(myReviewForDestinationProvider(widget.destinationId));
    final isSubmitting = ref.watch(submitReviewControllerProvider).isLoading;

    // Điền sẵn nội dung khi đang sửa review cũ.
    final existing = myReview.value;
    if (!_prefilled && existing != null) {
      _prefilled = true;
      _rating = existing.rating;
      _commentController.text = existing.comment;
    }

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.reviewsWrite)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                destinationName,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.lg),
              if (existing != null)
                Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  margin: const EdgeInsets.only(bottom: AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: const Text(
                    AppStrings.reviewsEditNote,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.primaryDark),
                  ),
                ),
              Text(
                AppStrings.reviewsYourRating,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: AppSpacing.sm),
              RatingStarsInput(
                value: _rating,
                onChanged: (value) => setState(() => _rating = value),
              ),
              const SizedBox(height: AppSpacing.lg),
              TextField(
                controller: _commentController,
                maxLines: 6,
                maxLength: 500,
                decoration: const InputDecoration(
                  hintText: AppStrings.reviewsCommentHint,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              FilledButton(
                onPressed: isSubmitting ? null : _submit,
                child: isSubmitting
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text(AppStrings.reviewsSubmit),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
