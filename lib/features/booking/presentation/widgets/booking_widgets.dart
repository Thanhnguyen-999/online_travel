import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../domain/booking_draft.dart';

/// Thẻ tóm tắt điểm đến + ngày check-in/out (dùng ở Confirm & Review).
class BookingPlaceCard extends StatelessWidget {
  const BookingPlaceCard({super.key, required this.draft});

  final BookingDraft draft;

  @override
  Widget build(BuildContext context) {
    final d = draft.destination;
    final df = DateFormat('MMM dd');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: AppNetworkImage(
                url: d.coverImageUrl,
                width: 56,
                height: 56,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    d.name,
                    style: AppTypography.lato(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(Icons.place_outlined,
                          size: 14, color: AppColors.primary),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Text(
                          '${d.name}, ${d.province}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.lato(
                            fontSize: 12,
                            color: AppColors.textSecondary,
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
        const SizedBox(height: AppSpacing.md),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: AppColors.primary),
          ),
          child: Row(
            children: [
              _dateCol('Check In', df.format(draft.checkIn),
                  DateFormat('EEE').format(draft.checkIn)),
              const SizedBox(width: AppSpacing.xl),
              _dateCol('Check Out', df.format(draft.checkOut),
                  DateFormat('EEE').format(draft.checkOut)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _dateCol(String label, String date, String day) => Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTypography.lato(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '$date  $day',
              style: AppTypography.lato(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
}

/// Hàng "nhãn — giá trị" trong bảng chi phí.
class BookingRow extends StatelessWidget {
  const BookingRow({
    super.key,
    required this.label,
    required this.value,
    this.bold = false,
    this.divider = true,
  });

  final String label;
  final String value;
  final bool bold;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: AppTypography.lato(
                  fontSize: 15,
                  fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                value,
                style: AppTypography.lato(
                  fontSize: 15,
                  fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        if (divider) const Divider(height: 1),
      ],
    );
  }
}
