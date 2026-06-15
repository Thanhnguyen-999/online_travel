import '../models/destination.dart';
import '../models/destination_filter.dart';
import '../models/travel_service.dart';

abstract interface class DestinationRepository {
  Future<List<Destination>> getAll();

  Future<List<Destination>> getFeatured();

  Future<Destination> getById(String id);

  Future<List<Destination>> search(DestinationFilter filter);

  Future<List<TravelService>> getServices(String destinationId);

  Future<TravelService> getServiceById(String destinationId, String serviceId);
}
