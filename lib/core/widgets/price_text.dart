import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../utils/currency_formatter.dart';

/// Giá tiền VND + hậu tố tùy chọn ("/người/ngày", "/đêm"...).
class PriceText extends StatelessWidget {
  const PriceText({
    super.key,
    required this.amount,
    this.suffix,
    this.style,
    this.compact = false,
  });

  final num amount;
  final String? suffix;
  final TextStyle? style;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final priceStyle = style ??
        Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            );
    return Text.rich(
      TextSpan(
        text: compact
            ? CurrencyFormatter.compact(amount)
            : CurrencyFormatter.format(amount),
        style: priceStyle,
        children: [
          if (suffix != null)
            TextSpan(
              text: suffix,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.textSecondary),
            ),
        ],
      ),
    );
  }
}
