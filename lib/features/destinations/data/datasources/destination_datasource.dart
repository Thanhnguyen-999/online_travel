import '../../domain/models/destination.dart';
import '../../domain/models/travel_service.dart';

/// Nguồn dữ liệu điểm đến + dịch vụ. Mock đọc JSON asset; Api gọi admin API.
abstract interface class DestinationDataSource {
  Future<List<Destination>> fetchDestinations();

  Future<List<TravelService>> fetchServices();
}
