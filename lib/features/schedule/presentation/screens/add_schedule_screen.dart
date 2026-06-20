import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../auth/presentation/widgets/auth_widgets.dart';
import '../../../destinations/domain/models/travel_service.dart';
import '../../domain/schedule_item.dart';
import '../providers/schedule_providers.dart';

/// Thêm/sửa một mục lịch trình.
class AddScheduleScreen extends ConsumerStatefulWidget {
  const AddScheduleScreen({super.key, this.existing, this.initialDate});

  final ScheduleItem? existing;
  final DateTime? initialDate;

  @override
  ConsumerState<AddScheduleScreen> createState() => _AddScheduleScreenState();
}

class _AddScheduleScreenState extends ConsumerState<AddScheduleScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _place;
  late final TextEditingController _cost;
  late final TextEditingController _serviceType;

  late DateTime _date;
  late TimeOfDay _time;
  String? _serviceId;
  String? _serviceName;
  String? _serviceImageUrl;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _place = TextEditingController(text: e?.place ?? '');
    _cost = TextEditingController(
        text: e != null && e.cost > 0 ? e.cost.toString() : '');
    _serviceType = TextEditingController(text: e?.serviceType ?? '');
    final now = DateTime.now();
    _date = e?.dateTime ?? widget.initialDate ?? now;
    _time = TimeOfDay.fromDateTime(e?.dateTime ?? now);
    _serviceId = e?.serviceId;
    _serviceName = e?.serviceName;
    _serviceImageUrl = e?.serviceImageUrl;
  }

  @override
  void dispose() {
    _place.dispose();
    _cost.dispose();
    _serviceType.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _time);
    if (picked != null) setState(() => _time = picked);
  }

  Future<void> _pickService() async {
    final service =
        await context.push<TravelService>(RoutePaths.servicePicker);
    if (service == null) return;
    setState(() {
      _serviceId = service.id;
      _serviceName = service.name;
      _serviceImageUrl = service.media.isNotEmpty
          ? (service.media.first.thumbnailUrl ?? service.media.first.url)
          : null;
      if (_serviceType.text.trim().isEmpty) {
        _serviceType.text = service.type.labelVi;
      }
      if (_cost.text.trim().isEmpty) {
        _cost.text = service.priceMin.toString();
      }
    });
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final dateTime = DateTime(
      _date.year,
      _date.month,
      _date.day,
      _time.hour,
      _time.minute,
    );
    final item = ScheduleItem(
      id: widget.existing?.id ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      dateTime: dateTime,
      place: _place.text.trim(),
      cost: int.tryParse(_cost.text.trim()) ?? 0,
      serviceType: _serviceType.text.trim(),
      serviceId: _serviceId,
      serviceName: _serviceName,
      serviceImageUrl: _serviceImageUrl,
    );
    ref.read(scheduleProvider.notifier).save(item);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          _isEdit ? 'Sửa lịch trình' : 'Thêm lịch trình',
          style: AppTypography.lato(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          if (_isEdit)
            IconButton(
              onPressed: () {
                ref.read(scheduleProvider.notifier).remove(widget.existing!.id);
                context.pop();
              },
              icon: const Icon(Icons.delete_outline_rounded,
                  color: AppColors.error),
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          children: [
            Row(
              children: [
                Expanded(
                  child: _PickerField(
                    label: 'Ngày',
                    icon: Icons.calendar_today_rounded,
                    value: DateFormat('dd/MM/yyyy').format(_date),
                    onTap: _pickDate,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: _PickerField(
                    label: 'Giờ',
                    icon: Icons.access_time_rounded,
                    value: _time.format(context),
                    onTap: _pickTime,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            AuthField(
              label: 'Đi chơi ở đâu',
              controller: _place,
              hint: 'VD: Hồ Xuân Hương, chợ đêm Đà Lạt...',
              icon: Icons.place_outlined,
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Nhập địa điểm' : null,
            ),
            const SizedBox(height: AppSpacing.lg),
            AuthField(
              label: 'Chi phí (₫)',
              controller: _cost,
              hint: 'VD: 500000',
              icon: Icons.payments_outlined,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: AppSpacing.lg),
            AuthField(
              label: 'Dịch vụ là gì',
              controller: _serviceType,
              hint: 'VD: Khách sạn, ăn uống, tham quan...',
              icon: Icons.miscellaneous_services_outlined,
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Chọn dịch vụ',
              style: AppTypography.lato(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6),
            _ServicePickerTile(
              name: _serviceName,
              imageUrl: _serviceImageUrl,
              onTap: _pickService,
              onClear: _serviceName == null
                  ? null
                  : () => setState(() {
                        _serviceId = null;
                        _serviceName = null;
                        _serviceImageUrl = null;
                      }),
            ),
            const SizedBox(height: AppSpacing.xxl),
            FilledButton(
              onPressed: _save,
              child: Text(_isEdit ? 'Lưu thay đổi' : 'Thêm vào lịch trình'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PickerField extends StatelessWidget {
  const _PickerField({
    required this.label,
    required this.icon,
    required this.value,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final String value;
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
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.divider),
            ),
            child: Row(
              children: [
                Icon(icon, size: 18, color: AppColors.textSecondary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    value,
                    style: AppTypography.lato(
                      fontSize: 15,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ServicePickerTile extends StatelessWidget {
  const _ServicePickerTile({
    required this.name,
    required this.imageUrl,
    required this.onTap,
    this.onClear,
  });

  final String? name;
  final String? imageUrl;
  final VoidCallback onTap;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          children: [
            if (imageUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.md),
                child: AppNetworkImage(url: imageUrl!, width: 48, height: 48),
              )
            else
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: const Icon(Icons.add_photo_alternate_outlined,
                    color: AppColors.textSecondary),
              ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                name ?? 'Chọn dịch vụ kèm hình ảnh',
                style: AppTypography.lato(
                  fontSize: 15,
                  color: name == null
                      ? AppColors.textSecondary
                      : AppColors.textPrimary,
                ),
              ),
            ),
            if (onClear != null)
              IconButton(
                onPressed: onClear,
                icon: const Icon(Icons.close_rounded,
                    size: 20, color: AppColors.textSecondary),
              )
            else
              const Icon(Icons.chevron_right_rounded,
                  color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}
