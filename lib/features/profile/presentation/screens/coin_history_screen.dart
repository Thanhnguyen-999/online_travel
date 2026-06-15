import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/app_async_value_view.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../coins/presentation/providers/coin_providers.dart';

class CoinHistoryScreen extends ConsumerWidget {
  const CoinHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(coinHistoryProvider);
    final balance = ref.watch(coinBalanceProvider).value ?? 0;

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.coinHistory)),
      body: AppAsyncValueView(
        value: history,
        onRetry: () => ref.invalidate(coinHistoryProvider),
        builder: (transactions) {
          if (transactions.isEmpty) {
            return const EmptyState(
              icon: Icons.monetization_on_outlined,
              message: AppStrings.coinHistoryEmpty,
            );
          }
          return ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.monetization_on_rounded,
                        color: AppColors.coin,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        '${AppStrings.coinBalance}: $balance ${AppStrings.coinUnit}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              for (final tx in transactions)
                Card(
                  margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: ListTile(
                    leading: Icon(
                      tx.amount >= 0
                          ? Icons.add_circle_outline_rounded
                          : Icons.remove_circle_outline_rounded,
                      color: tx.amount >= 0
                          ? AppColors.success
                          : AppColors.error,
                    ),
                    title: Text(tx.reason.labelVi),
                    subtitle: Text(DateFormatter.dmy(tx.createdAt)),
                    trailing: Text(
                      '${tx.amount >= 0 ? '+' : ''}${tx.amount} ${AppStrings.coinUnit}',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: tx.amount >= 0
                            ? AppColors.success
                            : AppColors.error,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
