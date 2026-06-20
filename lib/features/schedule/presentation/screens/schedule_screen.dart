import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../domain/schedule_item.dart';
import '../providers/schedule_providers.dart';

/// Lịch trình chuyến đi — bố cục lịch tháng (theo Figma "Choose Date"):
/// chọn ngày trên lịch, các mục của ngày đó hiển thị bên dưới.
class ScheduleScreen extends ConsumerStatefulWidget {
  const ScheduleScreen({super.key});

  @override
  ConsumerState<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends ConsumerState<ScheduleScreen> {
  late DateTime _month;
  late DateTime _selected;

  static const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  static const _monthsVi = [
    'Tháng 1', 'Tháng 2', 'Tháng 3', 'Tháng 4', 'Tháng 5', 'Tháng 6',
    'Tháng 7', 'Tháng 8', 'Tháng 9', 'Tháng 10', 'Tháng 11', 'Tháng 12',
  ];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selected = DateTime(now.year, now.month, now.day);
    _month = DateTime(now.year, now.month);
  }

  bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(scheduleProvider);
    final daysWithItems = items.map((e) => DateTime(
          e.dateTime.year,
          e.dateTime.month,
          e.dateTime.day,
        ));
    final dayKeys =
        daysWithItems.map((d) => DateFormat('yyyy-MM-dd').format(d)).toSet();

    final dayItems = items
        .where((e) => _sameDay(e.dateTime, _selected))
        .toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Lịch trình',
          style: AppTypography.lato(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () => context.push(RoutePaths.scheduleAdd, extra: _selected),
        child: const Icon(Icons.add_rounded, color: Colors.white),
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 96),
          children: [
            _calendarHeader(),
            const SizedBox(height: AppSpacing.md),
            _weekdayRow(),
            const SizedBox(height: AppSpacing.sm),
            _dayGrid(dayKeys),
            const Divider(height: 32, indent: 20, endIndent: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Lịch trình ${DateFormat('dd/MM/yyyy').format(_selected)}',
                style: AppTypography.lato(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            if (dayItems.isEmpty)
              _emptyDay()
            else
              for (final item in dayItems) _ScheduleCard(item: item),
          ],
        ),
      ),
    );
  }

  Widget _calendarHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, AppSpacing.md, 12, 0),
      child: Row(
        children: [
          Text(
            _monthsVi[_month.month - 1],
            style: AppTypography.lato(
              fontSize: 18,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            '${_month.year}',
            style: AppTypography.lato(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () => setState(
                () => _month = DateTime(_month.year, _month.month - 1)),
            icon: const Icon(Icons.chevron_left_rounded),
          ),
          IconButton(
            onPressed: () => setState(
                () => _month = DateTime(_month.year, _month.month + 1)),
            icon: const Icon(Icons.chevron_right_rounded),
          ),
        ],
      ),
    );
  }

  Widget _weekdayRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          for (final w in _weekdays)
            Expanded(
              child: Text(
                w,
                textAlign: TextAlign.center,
                style: AppTypography.lato(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _dayGrid(Set<String> dayKeys) {
    final first = DateTime(_month.year, _month.month, 1);
    final daysInMonth = DateTime(_month.year, _month.month + 1, 0).day;
    final leading = first.weekday - 1; // Mon-first
    final today = DateTime.now();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: GridView.count(
        crossAxisCount: 7,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        childAspectRatio: 1,
        children: [
          for (var i = 0; i < leading; i++) const SizedBox(),
          for (var day = 1; day <= daysInMonth; day++)
            _DayCell(
              day: day,
              selected: _sameDay(
                DateTime(_month.year, _month.month, day),
                _selected,
              ),
              isToday: _sameDay(
                DateTime(_month.year, _month.month, day),
                today,
              ),
              hasItems: dayKeys.contains(
                '${_month.year.toString().padLeft(4, '0')}-'
                '${_month.month.toString().padLeft(2, '0')}-'
                '${day.toString().padLeft(2, '0')}',
              ),
              onTap: () => setState(() =>
                  _selected = DateTime(_month.year, _month.month, day)),
            ),
        ],
      ),
    );
  }

  Widget _emptyDay() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, AppSpacing.xl, 20, 0),
      child: Column(
        children: [
          const Icon(Icons.event_available_outlined,
              size: 48, color: AppColors.textSecondary),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Chưa có lịch trình cho ngày này.',
            style: AppTypography.lato(
                fontSize: 14, color: AppColors.textSecondary),
          ),
          const SizedBox(height: AppSpacing.md),
          OutlinedButton.icon(
            onPressed: () =>
                context.push(RoutePaths.scheduleAdd, extra: _selected),
            icon: const Icon(Icons.add_rounded, size: 18),
            label: const Text('Thêm mục'),
          ),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.selected,
    required this.isToday,
    required this.hasItems,
    required this.onTap,
  });

  final int day;
  final bool selected;
  final bool isToday;
  final bool hasItems;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color textColor;
    if (selected) {
      textColor = Colors.white;
    } else if (hasItems) {
      textColor = AppColors.primary;
    } else {
      textColor = AppColors.textPrimary;
    }

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: selected ? AppColors.primary : Colors.transparent,
              border: isToday && !selected
                  ? Border.all(color: AppColors.primary)
                  : null,
            ),
            child: Text(
              '$day',
              style: AppTypography.lato(
                fontSize: 16,
                fontWeight:
                    (selected || hasItems) ? FontWeight.w700 : FontWeight.w400,
                color: textColor,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: hasItems && !selected
                  ? AppColors.accent
                  : Colors.transparent,
            ),
          ),
        ],
      ),
    );
  }
}

class _ScheduleCard extends ConsumerWidget {
  const _ScheduleCard({required this.item});
  final ScheduleItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Dismissible(
      key: ValueKey(item.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.error,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: const Icon(Icons.delete_outline_rounded, color: Colors.white),
      ),
      onDismissed: (_) => ref.read(scheduleProvider.notifier).remove(item.id),
      child: GestureDetector(
        onTap: () => context.push(RoutePaths.scheduleAdd, extra: item),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: AppColors.divider),
          ),
          child: Row(
            children: [
              Text(
                DateFormat('HH:mm').format(item.dateTime),
                style: AppTypography.lato(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Container(width: 1, height: 48, color: AppColors.divider),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.place,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.lato(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    if (item.serviceType.isNotEmpty ||
                        item.serviceName != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        [
                          if (item.serviceType.isNotEmpty) item.serviceType,
                          if (item.serviceName != null) item.serviceName,
                        ].join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.lato(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                    if (item.cost > 0) ...[
                      const SizedBox(height: 4),
                      Text(
                        CurrencyFormatter.format(item.cost),
                        style: AppTypography.lato(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.accent,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (item.serviceImageUrl != null) ...[
                const SizedBox(width: AppSpacing.md),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  child: AppNetworkImage(
                    url: item.serviceImageUrl!,
                    width: 56,
                    height: 56,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
