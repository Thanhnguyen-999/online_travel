import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/app_async_value_view.dart';
import '../../../destinations/presentation/providers/destination_providers.dart';
import '../../domain/booking_draft.dart';
import '../widgets/booking_widgets.dart';

/// Xác nhận đặt chỗ — bảng chi phí + thẻ điểm đến. Proceed to pay → thanh toán.
class ConfirmBookingScreen extends ConsumerWidget {
  const ConfirmBookingScreen({super.key, required this.destinationId});

  final String destinationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(destinationProvider(destinationId));
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Confirm Booking',
          style: AppTypography.lato(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: AppAsyncValueView(
        value: async,
        onRetry: () => ref.invalidate(destinationProvider(destinationId)),
        builder: (destination) {
          final draft = BookingDraft.initial(destination);
          final df = DateFormat('MMM dd');
          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  children: [
                    const SizedBox(height: AppSpacing.sm),
                    BookingRow(
                      label: 'Price/Day',
                      value: CurrencyFormatter.format(draft.pricePerDay),
                    ),
                    BookingRow(
                      label: 'Dates',
                      value:
                          '${df.format(draft.checkIn)} - ${df.format(draft.checkOut)}',
                    ),
                    BookingRow(label: 'Room', value: '${draft.rooms} Room'),
                    BookingRow(label: 'Guest', value: '${draft.guests} Guest'),
                    BookingRow(
                        label: 'Number of Days', value: '${draft.nights} Days'),
                    BookingRow(
                      label: 'Tax',
                      value: CurrencyFormatter.format(draft.tax),
                    ),
                    BookingRow(
                      label: 'Total',
                      value: CurrencyFormatter.format(draft.total),
                      bold: true,
                      divider: false,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    BookingPlaceCard(draft: draft),
                    const SizedBox(height: AppSpacing.xl),
                  ],
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, AppSpacing.md),
                  child: FilledButton(
                    onPressed: () =>
                        context.push(RoutePaths.makePayment, extra: draft),
                    child: const Text('Proceed to pay'),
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
