import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

/// Kết quả chọn ngày trả về cho màn trước.
typedef DateSelection = ({DateTime checkIn, DateTime checkOut, int guests});

/// Chọn ngày — lịch khoảng (check-in → check-out) + số khách.
class ChooseDateScreen extends StatefulWidget {
  const ChooseDateScreen({super.key, this.initial});

  final DateSelection? initial;

  @override
  State<ChooseDateScreen> createState() => _ChooseDateScreenState();
}

class _ChooseDateScreenState extends State<ChooseDateScreen> {
  late DateTime _month;
  DateTime? _checkIn;
  DateTime? _checkOut;
  int _guests = 2;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _checkIn = widget.initial?.checkIn ?? DateTime(now.year, now.month, now.day);
    _checkOut = widget.initial?.checkOut ?? _checkIn!.add(const Duration(days: 3));
    _guests = widget.initial?.guests ?? 2;
    _month = DateTime(_checkIn!.year, _checkIn!.month);
  }

  void _tapDay(DateTime day) {
    setState(() {
      if (_checkIn == null || _checkOut != null) {
        _checkIn = day;
        _checkOut = null;
      } else if (day.isAfter(_checkIn!)) {
        _checkOut = day;
      } else {
        _checkIn = day;
      }
    });
  }

  bool _inRange(DateTime d) =>
      _checkIn != null &&
      _checkOut != null &&
      d.isAfter(_checkIn!) &&
      d.isBefore(_checkOut!);

  bool _isEnd(DateTime d) =>
      _sameDay(d, _checkIn) || _sameDay(d, _checkOut);

  bool _sameDay(DateTime a, DateTime? b) =>
      b != null && a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) {
    final first = DateTime(_month.year, _month.month, 1);
    final daysInMonth = DateTime(_month.year, _month.month + 1, 0).day;
    final leading = first.weekday - 1; // Mon-first

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Choose Date',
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
              Text(
                DateFormat('MMMM yyyy').format(_month),
                style: AppTypography.lato(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () => setState(() =>
                    _month = DateTime(_month.year, _month.month - 1)),
                icon: const Icon(Icons.chevron_left_rounded),
              ),
              IconButton(
                onPressed: () => setState(() =>
                    _month = DateTime(_month.year, _month.month + 1)),
                icon: const Icon(Icons.chevron_right_rounded),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              for (final w in const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'])
                Expanded(
                  child: Text(
                    w,
                    textAlign: TextAlign.center,
                    style: AppTypography.lato(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          GridView.count(
            crossAxisCount: 7,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              for (var i = 0; i < leading; i++) const SizedBox(),
              for (var day = 1; day <= daysInMonth; day++)
                _DayCell(
                  day: day,
                  isEnd: _isEnd(DateTime(_month.year, _month.month, day)),
                  inRange: _inRange(DateTime(_month.year, _month.month, day)),
                  onTap: () =>
                      _tapDay(DateTime(_month.year, _month.month, day)),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.primary),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    _info('Check In', _checkIn),
                    _info('Check Out', _checkOut),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Column(
                  children: [
                    Text(
                      'Guests',
                      style: AppTypography.lato(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: _guests > 1
                              ? () => setState(() => _guests--)
                              : null,
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Text(
                          '$_guests',
                          style: AppTypography.lato(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        IconButton(
                          onPressed: () => setState(() => _guests++),
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          FilledButton(
            onPressed: (_checkIn != null && _checkOut != null)
                ? () => context.pop<DateSelection>(
                      (
                        checkIn: _checkIn!,
                        checkOut: _checkOut!,
                        guests: _guests,
                      ),
                    )
                : null,
            child: const Text('Save changes'),
          ),
        ],
      ),
    );
  }

  Widget _info(String label, DateTime? date) => Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTypography.lato(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              date == null ? '—' : DateFormat('MMM dd · EEE').format(date),
              style: AppTypography.lato(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      );
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.isEnd,
    required this.inRange,
    required this.onTap,
  });

  final int day;
  final bool isEnd;
  final bool inRange;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isEnd
              ? AppColors.primary
              : inRange
                  ? AppColors.primaryLight
                  : Colors.transparent,
        ),
        alignment: Alignment.center,
        child: Text(
          '$day',
          style: AppTypography.lato(
            fontSize: 14,
            fontWeight: isEnd ? FontWeight.w700 : FontWeight.w400,
            color: isEnd ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
