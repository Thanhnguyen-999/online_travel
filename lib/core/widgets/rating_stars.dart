import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Hiển thị số sao (read-only).
class RatingStars extends StatelessWidget {
  const RatingStars({super.key, required this.rating, this.size = 16});

  final double rating;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final filled = rating >= i + 1;
        final half = !filled && rating > i && rating < i + 1;
        return Icon(
          filled
              ? Icons.star_rounded
              : half
                  ? Icons.star_half_rounded
                  : Icons.star_outline_rounded,
          size: size,
          color: AppColors.star,
        );
      }),
    );
  }
}

/// Chọn số sao (input cho form viết review).
class RatingStarsInput extends StatelessWidget {
  const RatingStarsInput({
    super.key,
    required this.value,
    required this.onChanged,
    this.size = 40,
  });

  final int value;
  final ValueChanged<int> onChanged;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (i) {
        return IconButton(
          onPressed: () => onChanged(i + 1),
          icon: Icon(
            value > i ? Icons.star_rounded : Icons.star_outline_rounded,
            size: size,
            color: value > i ? AppColors.star : AppColors.textSecondary,
          ),
        );
      }),
    );
  }
}
