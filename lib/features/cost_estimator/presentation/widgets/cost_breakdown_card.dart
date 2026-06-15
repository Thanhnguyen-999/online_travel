import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/models/cost_estimate.dart';

/// Bảng chi tiết chi phí: từng dòng kèm diễn giải công thức + tổng.
class CostBreakdownCard extends StatelessWidget {
  const CostBreakdownCard({super.key, required this.estimate});

  final CostEstimate estimate;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          children: [
            for (final line in estimate.lines) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          line.label,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          line.note,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Text(
                    CurrencyFormatter.format(line.amount),
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                child: Divider(height: 1),
              ),
            ],
            Row(
              children: [
                Expanded(
                  child: Text(
                    AppStrings.estimatorTotal,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Text(
                  CurrencyFormatter.format(estimate.total),
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                Expanded(
                  child: Text(
                    AppStrings.estimatorPerPerson,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                Text(
                  CurrencyFormatter.format(estimate.perPerson),
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(color: AppColors.primaryDark),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
