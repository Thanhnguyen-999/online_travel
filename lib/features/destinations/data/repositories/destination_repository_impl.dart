import '../../../../core/error/app_exception.dart';
import '../../../../core/utils/vietnamese_text.dart';
import '../../domain/models/destination.dart';
import '../../domain/models/destination_filter.dart';
import '../../domain/models/travel_service.dart';
import '../../domain/repositories/destination_repository.dart';
import '../datasources/destination_datasource.dart';

class DestinationRepositoryImpl implements DestinationRepository {
  DestinationRepositoryImpl(this._dataSource);

  final DestinationDataSource _dataSource;

  @override
  Future<List<Destination>> getAll() => _dataSource.fetchDestinations();

  @override
  Future<List<Destination>> getFeatured() async {
    final all = await _dataSource.fetchDestinations();
    return all.where((d) => d.isFeatured).toList();
  }

  @override
  Future<Destination> getById(String id) async {
    final all = await _dataSource.fetchDestinations();
    final found = all.where((d) => d.id == id).firstOrNull;
    if (found == null) {
      throw const NotFoundException('Không tìm thấy điểm đến.');
    }
    return found;
  }

  @override
  Future<List<Destination>> search(DestinationFilter filter) async {
    final all = await _dataSource.fetchDestinations();
    return applyFilter(all, filter);
  }

  @override
  Future<List<TravelService>> getServices(String destinationId) async {
    final all = await _dataSource.fetchServices();
    return all.where((s) => s.destinationId == destinationId).toList();
  }

  @override
  Future<TravelService> getServiceById(
    String destinationId,
    String serviceId,
  ) async {
    final services = await getServices(destinationId);
    final found = services.where((s) => s.id == serviceId).firstOrNull;
    if (found == null) {
      throw const NotFoundException('Không tìm thấy dịch vụ.');
    }
    return found;
  }

  /// Lọc thuần (static) — unit test trực tiếp không cần datasource.
  static List<Destination> applyFilter(
    List<Destination> all,
    DestinationFilter filter,
  ) {
    return all.where((d) {
      if (filter.hasQuery) {
        final haystack = '${d.name} ${d.province} ${d.tags.join(' ')}';
        if (!VietnameseText.matches(haystack, filter.query)) return false;
      }
      if (filter.season != null &&
          !d.suitableSeasons.contains(filter.season)) {
        return false;
      }
      if (filter.guests != null && d.maxGuests < filter.guests!) return false;
      if (filter.minPrice != null &&
          d.avgPricePerPersonPerDay < filter.minPrice!) {
        return false;
      }
      if (filter.maxPrice != null &&
          d.avgPricePerPersonPerDay > filter.maxPrice!) {
        return false;
      }
      return true;
    }).toList();
  }
}
