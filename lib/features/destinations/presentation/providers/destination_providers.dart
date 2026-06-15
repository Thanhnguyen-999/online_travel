import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/providers/core_providers.dart';
import '../../data/datasources/api_destination_datasource.dart';
import '../../data/datasources/destination_datasource.dart';
import '../../data/datasources/mock_destination_datasource.dart';
import '../../data/repositories/destination_repository_impl.dart';
import '../../domain/models/destination.dart';
import '../../domain/models/travel_service.dart';
import '../../domain/repositories/destination_repository.dart';
import 'search_filter_controller.dart';

part 'destination_providers.g.dart';

@Riverpod(keepAlive: true)
DestinationDataSource destinationDataSource(Ref ref) => AppConfig.useMockData
    ? MockDestinationDataSource()
    : ApiDestinationDataSource(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
DestinationRepository destinationRepository(Ref ref) =>
    DestinationRepositoryImpl(ref.watch(destinationDataSourceProvider));

@riverpod
Future<List<Destination>> destinations(Ref ref) =>
    ref.watch(destinationRepositoryProvider).getAll();

@riverpod
Future<List<Destination>> featuredDestinations(Ref ref) =>
    ref.watch(destinationRepositoryProvider).getFeatured();

@riverpod
Future<Destination> destination(Ref ref, String id) =>
    ref.watch(destinationRepositoryProvider).getById(id);

@riverpod
Future<List<TravelService>> destinationServices(Ref ref, String destinationId) =>
    ref.watch(destinationRepositoryProvider).getServices(destinationId);

@riverpod
Future<TravelService> travelServiceDetail(
  Ref ref,
  String destinationId,
  String serviceId,
) =>
    ref
        .watch(destinationRepositoryProvider)
        .getServiceById(destinationId, serviceId);

/// Kết quả tìm kiếm — tự tính lại khi bộ lọc thay đổi.
@riverpod
Future<List<Destination>> searchResults(Ref ref) {
  final filter = ref.watch(searchFilterProvider);
  return ref.watch(destinationRepositoryProvider).search(filter);
}
