import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_async_value_view.dart';
import '../../../booking/presentation/screens/choose_date_screen.dart';
import '../../domain/models/destination.dart';
import '../providers/destination_providers.dart';
import '../widgets/place_hero.dart';

/// Màn đặt chỗ / giờ mở cửa — bố cục theo Figma "Booking hours".
class PlaceBookingScreen extends ConsumerStatefulWidget {
  const PlaceBookingScreen({super.key, required this.destinationId});

  final String destinationId;

  @override
  ConsumerState<PlaceBookingScreen> createState() =>
      _PlaceBookingScreenState();
}

class _PlaceBookingScreenState extends ConsumerState<PlaceBookingScreen> {
  late DateTime _checkIn;
  late DateTime _checkOut;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _checkIn = DateTime(now.year, now.month, now.day);
    _checkOut = _checkIn.add(const Duration(days: 3));
  }

  Future<void> _pick({required bool checkIn}) async {
    final initial = checkIn ? _checkIn : _checkOut;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked == null) return;
    setState(() {
      if (checkIn) {
        _checkIn = picked;
        if (!_checkOut.isAfter(_checkIn)) {
          _checkOut = _checkIn.add(const Duration(days: 1));
        }
      } else {
        _checkOut = picked;
      }
    });
  }

  Future<void> _openChooseDate() async {
    final result = await context.push<DateSelection>(
      RoutePaths.chooseDate,
      extra: (checkIn: _checkIn, checkOut: _checkOut, guests: 2),
    );
    if (result != null) {
      setState(() {
        _checkIn = result.checkIn;
        _checkOut = result.checkOut;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final destinationAsync =
        ref.watch(destinationProvider(widget.destinationId));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: AppAsyncValueView(
        value: destinationAsync,
        onRetry: () =>
            ref.invalidate(destinationProvider(widget.destinationId)),
        builder: (destination) => _body(context, destination),
      ),
    );
  }

  Widget _body(BuildContext context, Destination destination) {
    final id = destination.id;
    return LayoutBuilder(
      builder: (context, constraints) {
        final heroHeight = constraints.maxHeight * 0.42;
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
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
                      child: _content(context, destination, id),
                    ),
                  ],
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: PlaceCircleButton(
                  icon: Icons.arrow_back_ios_new_rounded,
                  onTap: () => context.pop(),
                ),
              ),
            ),
          ],
          ),
        );
      },
    );
  }

  Widget _content(BuildContext context, Destination destination, String id) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tabs.
        Row(
          children: [
            _Tab(label: 'Details', selected: true, onTap: () {}),
            _Tab(
              label: 'Reviews',
              onTap: () => context.push(RoutePaths.reviews(id)),
            ),
            _Tab(
              label: 'Photos',
              onTap: () => context.push(RoutePaths.media(id)),
            ),
            _Tab(
              label: 'Choose date',
              highlighted: true,
              onTap: _openChooseDate,
            ),
          ],
        ),
        const Divider(height: 28),
        Text(
          destination.name,
          style: AppTypography.josefin(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            const Icon(Icons.place_outlined,
                size: 16, color: AppColors.primary),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                '${destination.name}, ${destination.province}',
                style: AppTypography.lato(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            const Icon(Icons.directions_outlined,
                size: 16, color: AppColors.primary),
            const SizedBox(width: 4),
            Text(
              'Directions',
              style: AppTypography.lato(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            const Icon(Icons.public_rounded,
                size: 16, color: AppColors.primary),
            const SizedBox(width: 4),
            Text(
              'Visit Website',
              style: AppTypography.lato(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        const Divider(height: 28),
        Row(
          children: [
            const Icon(Icons.access_time_rounded,
                size: 18, color: AppColors.textPrimary),
            const SizedBox(width: AppSpacing.sm),
            Text(
              'Opening Hours',
              style: AppTypography.lato(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        const _OpeningHours(),
        const Divider(height: 28),
        Row(
          children: [
            Expanded(
              child: _DateBox(
                label: 'Check in',
                date: _checkIn,
                onTap: () => _pick(checkIn: true),
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: _DateBox(
                label: 'Check out',
                date: _checkOut,
                onTap: () => _pick(checkIn: false),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        FilledButton(
          onPressed: () => context.push(RoutePaths.confirmBooking(id)),
          child: const Text('Book Now'),
        ),
      ],
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.label,
    required this.onTap,
    this.selected = false,
    this.highlighted = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool selected;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final color = (selected || highlighted)
        ? AppColors.primary
        : AppColors.textSecondary;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          children: [
            Text(
              label,
              textAlign: TextAlign.center,
              style: AppTypography.lato(
                fontSize: 13,
                fontWeight:
                    (selected || highlighted) ? FontWeight.w700 : FontWeight.w500,
                color: color,
              ),
            ),
            const SizedBox(height: 6),
            if (selected)
              Container(width: 22, height: 2.5, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}

class _OpeningHours extends StatelessWidget {
  const _OpeningHours();

  static const _days = [
    'Sunday',
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
  ];

  @override
  Widget build(BuildContext context) {
    // DateTime.weekday: Mon=1..Sun=7 → ánh xạ về index list (Sun=0).
    final todayIdx = DateTime.now().weekday % 7;
    return Column(
      children: [
        for (var i = 0; i < _days.length; i++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _days[i],
                  style: AppTypography.lato(
                    fontSize: 15,
                    fontWeight:
                        i == todayIdx ? FontWeight.w700 : FontWeight.w400,
                    color: i == todayIdx
                        ? AppColors.primary
                        : AppColors.textPrimary,
                  ),
                ),
                Text(
                  '24 Hours',
                  style: AppTypography.lato(
                    fontSize: 15,
                    color: i == todayIdx
                        ? AppColors.primary
                        : AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _DateBox extends StatelessWidget {
  const _DateBox({
    required this.label,
    required this.date,
    required this.onTap,
  });

  final String label;
  final DateTime date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.lato(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.sm),
              border: Border.all(color: AppColors.divider),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  DateFormat('MMM dd · EEE').format(date),
                  style: AppTypography.lato(
                    fontSize: 13,
                    color: AppColors.textPrimary,
                  ),
                ),
                const Icon(Icons.keyboard_arrow_down_rounded,
                    size: 18, color: AppColors.textSecondary),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
