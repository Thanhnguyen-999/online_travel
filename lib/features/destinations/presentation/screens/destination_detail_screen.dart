import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/app_async_value_view.dart';
import '../../domain/models/destination.dart';
import '../providers/destination_providers.dart';
import '../widgets/place_hero.dart';

/// Chi tiết điểm đến — bố cục theo Figma "Detail".
class DestinationDetailScreen extends ConsumerWidget {
  const DestinationDetailScreen({super.key, required this.destinationId});

  final String destinationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final destinationAsync = ref.watch(destinationProvider(destinationId));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: AppAsyncValueView(
        value: destinationAsync,
        onRetry: () => ref.invalidate(destinationProvider(destinationId)),
        builder: (destination) => _DetailBody(destination: destination),
      ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  const _DetailBody({required this.destination});

  final Destination destination;

  @override
  Widget build(BuildContext context) {
    final id = destination.id;
    return LayoutBuilder(
      builder: (context, constraints) {
        final heroHeight = constraints.maxHeight * 0.52;
        return SizedBox(
          height: constraints.maxHeight,
          width: constraints.maxWidth,
          child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: heroHeight,
              child: PlaceHeroImage(url: destination.coverImageUrl),
            ),
            Positioned.fill(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: heroHeight - 28),
                    Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(28),
                        ),
                      ),
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
                      child: _DetailContent(destination: destination),
                    ),
                  ],
                ),
              ),
            ),
            // Nút back + badge số ảnh — đặt trên cùng để bấm được.
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: PlaceCircleButton(
                  icon: Icons.arrow_back_ios_new_rounded,
                  onTap: () => context.pop(),
                ),
              ),
            ),
            Positioned(
              right: 20,
              top: heroHeight - 60,
              child: GestureDetector(
                onTap: () => context.push(RoutePaths.media(id)),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.45),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '+${destination.photos.length}',
                    style: AppTypography.lato(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
          ),
        );
      },
    );
  }
}

class _DetailContent extends StatelessWidget {
  const _DetailContent({required this.destination});

  final Destination destination;

  @override
  Widget build(BuildContext context) {
    final id = destination.id;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                destination.name,
                style: AppTypography.josefin(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  height: 1.1,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Text.rich(
              TextSpan(
                text: CurrencyFormatter.compact(
                  destination.avgPricePerPersonPerDay,
                ),
                style: AppTypography.lato(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
                children: [
                  TextSpan(
                    text: '/ngày',
                    style: AppTypography.lato(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          'Tổng quan',
          style: AppTypography.lato(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            _Stat(
              icon: Icons.group_outlined,
              label: 'NHÓM TỐI ĐA',
              value: '≤ ${destination.maxGuests} khách',
            ),
            const SizedBox(width: AppSpacing.xl),
            _Stat(
              icon: Icons.star_rounded,
              iconColor: AppColors.star,
              label: 'ĐÁNH GIÁ',
              value: '${destination.rating} (${destination.reviewCount})',
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          destination.description,
          maxLines: 4,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.lato(
            fontSize: 14,
            height: 1.5,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        FilledButton(
          onPressed: () => context.push(RoutePaths.confirmBooking(id)),
          child: const Text('Đặt ngay'),
        ),
        const SizedBox(height: AppSpacing.md),
        OutlinedButton(
          onPressed: () => context.push(RoutePaths.booking(id)),
          child: const Text('Xem chi tiết'),
        ),
        const SizedBox(height: AppSpacing.xs),
        Center(
          child: TextButton(
            onPressed: () => context.push('${RoutePaths.estimator}?dest=$id'),
            child: Text(
              'Ước tính chi phí chuyến đi',
              style: AppTypography.lato(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({
    required this.icon,
    required this.label,
    required this.value,
    this.iconColor = AppColors.primary,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 26, color: iconColor),
        const SizedBox(width: AppSpacing.sm),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTypography.lato(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: AppTypography.lato(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
