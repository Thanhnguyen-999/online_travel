import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../domain/booking_draft.dart';

/// Xem lại đặt phòng — tóm tắt chi phí, thông tin thanh toán, chính sách.
class ReviewReservationScreen extends StatelessWidget {
  const ReviewReservationScreen({super.key, required this.draft});

  final BookingDraft draft;

  @override
  Widget build(BuildContext context) {
    final d = draft.destination;
    final df = DateFormat('MMM dd');
    final dfRow = DateFormat('EEE, MMM dd');
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Review Reservation',
          style: AppTypography.lato(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.md),
                child: AppNetworkImage(
                    url: d.coverImageUrl, width: 56, height: 56),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      d.name,
                      style: AppTypography.lato(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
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
          const SizedBox(height: AppSpacing.xl),
          _label('Stay information'),
          const SizedBox(height: AppSpacing.sm),
          Text(
            '${df.format(draft.checkIn)}-${DateFormat('dd').format(draft.checkOut)} (${draft.nights} Nights)',
            style: AppTypography.lato(fontSize: 15, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 4),
          Text(
            '${draft.rooms} Room, ${draft.guests} Guests',
            style: AppTypography.lato(fontSize: 15, color: AppColors.textPrimary),
          ),
          const Divider(height: 32),
          _label('Summary of charges'),
          const SizedBox(height: AppSpacing.sm),
          for (var i = 0; i < draft.nights; i++)
            _chargeRow(
              dfRow.format(draft.checkIn.add(Duration(days: i))),
              CurrencyFormatter.format(draft.pricePerDay),
            ),
          _chargeRow('Tax', CurrencyFormatter.format(draft.tax)),
          const Divider(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: AppTypography.lato(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                CurrencyFormatter.format(draft.total),
                style: AppTypography.lato(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const Divider(height: 32),
          _label('Payment Information'),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Container(
                width: 42,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1F71),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'VISA',
                  style: AppTypography.lato(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Text(
                '••••  8979',
                style: AppTypography.lato(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const Divider(height: 32),
          _label('Modifying'),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Any change in the length or dates of a reservation may result in a rate change',
            style: AppTypography.lato(
              fontSize: 14,
              height: 1.4,
              color: AppColors.textPrimary,
            ),
          ),
          const Divider(height: 32),
          _label('Cancelation Policy'),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'You may cancel your reservation for no charge, before 3 days\' arrival. '
            'Please note that we will assess a fee of ${CurrencyFormatter.format(draft.total)} '
            'if you must cancel after this deadline.',
            style: AppTypography.lato(
              fontSize: 14,
              height: 1.4,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          FilledButton(
            onPressed: () => context.push(RoutePaths.bookingConfirmed),
            child: const Text('Book Now'),
          ),
        ],
      ),
    );
  }

  Widget _label(String t) => Text(
        t,
        style: AppTypography.lato(fontSize: 14, color: AppColors.textSecondary),
      );

  Widget _chargeRow(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: AppTypography.lato(
                    fontSize: 15, color: AppColors.textPrimary)),
            Text(value,
                style: AppTypography.lato(
                    fontSize: 15, color: AppColors.textPrimary)),
          ],
        ),
      );
}
