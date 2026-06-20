import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../../core/storage/local_storage.dart';
import '../../../destinations/domain/models/travel_service.dart';
import '../../../destinations/presentation/providers/destination_providers.dart';
import '../../domain/schedule_item.dart';

/// Lịch trình do user thêm — lưu cục bộ qua LocalStorage, sắp theo thời gian.
/// (Provider thủ công, không dùng codegen để khỏi chạy build_runner.)
class ScheduleNotifier extends Notifier<List<ScheduleItem>> {
  @override
  List<ScheduleItem> build() {
    final raw =
        ref.read(localStorageProvider).getJsonList(StorageKeys.scheduleItems);
    return raw.map(ScheduleItem.fromJson).toList()..sort(_byTime);
  }

  static int _byTime(ScheduleItem a, ScheduleItem b) =>
      a.dateTime.compareTo(b.dateTime);

  void _persist() {
    ref.read(localStorageProvider).setJsonList(
          StorageKeys.scheduleItems,
          state.map((e) => e.toJson()).toList(),
        );
  }

  void save(ScheduleItem item) {
    final next = state.where((e) => e.id != item.id).toList()..add(item);
    next.sort(_byTime);
    state = next;
    _persist();
  }

  void remove(String id) {
    state = state.where((e) => e.id != id).toList();
    _persist();
  }
}

final scheduleProvider =
    NotifierProvider<ScheduleNotifier, List<ScheduleItem>>(
  ScheduleNotifier.new,
);

/// Tất cả dịch vụ (gộp từ mọi điểm đến) — cho màn chọn dịch vụ kèm ảnh.
final allServicesProvider = FutureProvider<List<TravelService>>((ref) async {
  final destinations = await ref.watch(destinationsProvider.future);
  final repo = ref.watch(destinationRepositoryProvider);
  final lists = await Future.wait(
    destinations.map((d) => repo.getServices(d.id)),
  );
  return lists.expand((e) => e).toList();
});
