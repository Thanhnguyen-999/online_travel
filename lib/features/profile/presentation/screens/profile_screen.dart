import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../auth/presentation/providers/auth_controller.dart';
import '../../../coins/presentation/providers/coin_providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final balance = ref.watch(coinBalanceProvider).value ?? 0;

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.profileTitle)),
      body: user == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: AppColors.primaryLight,
                      child: Text(
                        user.displayName.isEmpty
                            ? '?'
                            : user.displayName.characters.first.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user.displayName,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          Text(
                            user.email,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                Card(
                  color: AppColors.primary,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.monetization_on_rounded,
                          color: AppColors.coin,
                          size: 36,
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              AppStrings.coinBalance,
                              style: TextStyle(color: Colors.white70),
                            ),
                            Text(
                              '$balance ${AppStrings.coinUnit}',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(color: Colors.white),
                            ),
                          ],
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () =>
                              context.go(RoutePaths.coinHistory),
                          icon: const Icon(
                            Icons.chevron_right_rounded,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.rate_review_outlined),
                        title: const Text(AppStrings.myReviews),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => context.go(RoutePaths.myReviews),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.history_rounded),
                        title: const Text(AppStrings.coinHistory),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => context.go(RoutePaths.coinHistory),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                OutlinedButton.icon(
                  onPressed: () async {
                    await ref.read(authControllerProvider.notifier).logout();
                    if (context.mounted) context.go(RoutePaths.home);
                  },
                  icon: const Icon(Icons.logout_rounded,
                      color: AppColors.error),
                  label: const Text(
                    AppStrings.logout,
                    style: TextStyle(color: AppColors.error),
                  ),
                ),
              ],
            ),
    );
  }
}
