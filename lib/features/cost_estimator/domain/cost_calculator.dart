import '../../../core/constants/app_constants.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../destinations/domain/models/destination.dart';
import 'models/cost_estimate.dart';
import 'models/transport_rates.dart';
import 'models/trip_plan.dart';

/// Công thức ước tính chi phí chuyến đi — pure Dart, unit-tested.
///
/// Đơn giá theo điểm đến (`Destination.unitPrices`) và đơn giá phương tiện
/// (`TransportRates`) đều đến từ repository, nên khi API admin thay mock
/// thì công thức giữ nguyên.
abstract final class CostCalculator {
  static CostEstimate estimate({
    required TripPlan plan,
    required Destination destination,
    required TransportRates rates,
  }) {
    assert(plan.guests >= 1, 'Số khách tối thiểu 1');
    assert(plan.days >= 1, 'Số ngày tối thiểu 1');

    final prices = destination.unitPrices;
    final nights = plan.nights;
    final rooms = (plan.guests / AppConstants.guestsPerRoom).ceil();
    final distance = destination.distancesKm[plan.departureCity.name] ?? 0;

    final hotel = rooms * prices.hotelPerRoomPerNight * nights;
    final food = plan.guests * plan.days * prices.foodPerPersonPerDay;
    final fun =
        plan.guests * plan.days * prices.entertainmentPerPersonPerDay;

    final (transport, transportNote) = switch (plan.transportMode) {
      TransportMode.bus => (
          2 * distance * (rates.bus.perPersonPerKm ?? 0) * plan.guests,
          'Khứ hồi 2 × ${distance}km × '
              '${CurrencyFormatter.format(rates.bus.perPersonPerKm ?? 0)}/km × '
              '${plan.guests} khách',
        ),
      TransportMode.train => (
          2 * distance * (rates.train.perPersonPerKm ?? 0) * plan.guests,
          'Khứ hồi 2 × ${distance}km × '
              '${CurrencyFormatter.format(rates.train.perPersonPerKm ?? 0)}/km × '
              '${plan.guests} khách',
        ),
      TransportMode.plane => (
          2 * (rates.plane.basePerPerson ?? 0) * plan.guests,
          '2 chiều × ${CurrencyFormatter.format(rates.plane.basePerPerson ?? 0)}'
              '/người × ${plan.guests} khách',
        ),
      TransportMode.selfDrive => _selfDriveCost(plan, distance, rates),
    };

    final total = transport + hotel + food + fun;
    final perPerson = ((total / plan.guests) / 1000).round() * 1000;

    return CostEstimate(
      plan: plan,
      transportCost: transport,
      hotelCost: hotel,
      foodCost: food,
      entertainmentCost: fun,
      total: total,
      perPerson: perPerson,
      lines: [
        CostLineItem(
          label: 'Di chuyển (${plan.transportMode.labelVi})',
          amount: transport,
          note: transportNote,
        ),
        CostLineItem(
          label: 'Khách sạn',
          amount: hotel,
          note: nights == 0
              ? 'Đi trong ngày — không tính tiền phòng'
              : '$rooms phòng × '
                  '${CurrencyFormatter.format(prices.hotelPerRoomPerNight)} × '
                  '$nights đêm',
        ),
        CostLineItem(
          label: 'Ăn uống',
          amount: food,
          note: '${plan.guests} khách × ${plan.days} ngày × '
              '${CurrencyFormatter.format(prices.foodPerPersonPerDay)}',
        ),
        CostLineItem(
          label: 'Vui chơi',
          amount: fun,
          note: '${plan.guests} khách × ${plan.days} ngày × '
              '${CurrencyFormatter.format(prices.entertainmentPerPersonPerDay)}',
        ),
      ],
    );
  }

  static (int, String) _selfDriveCost(
    TripPlan plan,
    int distance,
    TransportRates rates,
  ) {
    final capacity = rates.selfDrive.vehicleCapacity ?? 5;
    final vehicles = (plan.guests / capacity).ceil();
    final cost = 2 * distance * (rates.selfDrive.perVehicleKm ?? 0) * vehicles;
    final note = 'Khứ hồi 2 × ${distance}km × '
        '${CurrencyFormatter.format(rates.selfDrive.perVehicleKm ?? 0)}/km × '
        '$vehicles xe';
    return (cost, note);
  }

  /// Máy bay chỉ gợi ý khi quãng đường đủ xa (mặc định ≥ 500km).
  static bool planeAvailable({
    required Destination destination,
    required DepartureCity from,
    required TransportRates rates,
  }) {
    final distance = destination.distancesKm[from.name] ?? 0;
    final minDistance =
        rates.plane.minDistanceKm ?? AppConstants.planeMinDistanceKm;
    return distance >= minDistance;
  }
}
