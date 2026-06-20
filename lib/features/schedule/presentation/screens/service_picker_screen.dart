import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/app_async_value_view.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../destinations/domain/models/travel_service.dart';
import '../providers/schedule_providers.dart';

/// Chọn một dịch vụ (kèm hình ảnh) — trả về TravelService qua pop.
class ServicePickerScreen extends ConsumerStatefulWidget {
  const ServicePickerScreen({super.key});

  @override
  ConsumerState<ServicePickerScreen> createState() =>
      _ServicePickerScreenState();
}

class _ServicePickerScreenState extends ConsumerState<ServicePickerScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(allServicesProvider);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Chọn dịch vụ',
          style: AppTypography.lato(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: AppAsyncValueView(
        value: async,
        onRetry: () => ref.invalidate(allServicesProvider),
        builder: (services) {
          final items = _query.isEmpty
              ? services
              : services
                  .where((s) =>
                      s.name.toLowerCase().contains(_query) ||
                      s.type.labelVi.toLowerCase().contains(_query))
                  .toList();
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              TextField(
                onChanged: (v) => setState(() => _query = v.toLowerCase()),
                style: AppTypography.lato(fontSize: 15),
                decoration: InputDecoration(
                  isDense: true,
                  filled: true,
                  fillColor: AppColors.surface,
                  hintText: 'Tìm dịch vụ...',
                  hintStyle: AppTypography.lato(
                      fontSize: 15, color: AppColors.textSecondary),
                  prefixIcon: const Icon(Icons.search_rounded,
                      size: 20, color: AppColors.textSecondary),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    borderSide: const BorderSide(color: AppColors.divider),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    borderSide: const BorderSide(color: AppColors.divider),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    borderSide:
                        const BorderSide(color: AppColors.primary, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              for (final s in items) _ServiceCard(service: s),
            ],
          );
        },
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.service});
  final TravelService service;

  @override
  Widget build(BuildContext context) {
    final imageUrl = service.media.isNotEmpty
        ? (service.media.first.thumbnailUrl ?? service.media.first.url)
        : null;
    return GestureDetector(
      onTap: () => context.pop(service),
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: imageUrl != null
                  ? AppNetworkImage(url: imageUrl, width: 64, height: 64)
                  : Container(
                      width: 64,
                      height: 64,
                      color: AppColors.surfaceVariant,
                      child: Icon(service.type.icon,
                          color: AppColors.textSecondary),
                    ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(service.type.icon,
                          size: 14, color: AppColors.primary),
                      const SizedBox(width: 4),
                      Text(
                        service.type.labelVi,
                        style: AppTypography.lato(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    service.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.lato(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded,
                          size: 14, color: AppColors.star),
                      const SizedBox(width: 2),
                      Text(
                        '${service.rating}',
                        style: AppTypography.lato(
                          fontSize: 12,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(
                          'từ ${CurrencyFormatter.compact(service.priceMin)}/${service.priceUnit}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.lato(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.accent,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
