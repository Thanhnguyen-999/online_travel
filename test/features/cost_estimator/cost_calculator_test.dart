import 'package:flutter_test/flutter_test.dart';
import 'package:online_travel/features/cost_estimator/domain/cost_calculator.dart';
import 'package:online_travel/features/cost_estimator/domain/models/transport_rates.dart';
import 'package:online_travel/features/cost_estimator/domain/models/trip_plan.dart';
import 'package:online_travel/features/destinations/domain/models/destination.dart';
import 'package:online_travel/features/destinations/domain/models/season.dart';

const _rates = TransportRates(
  bus: ModeRate(perPersonPerKm: 700),
  train: ModeRate(perPersonPerKm: 900),
  plane: ModeRate(basePerPerson: 1200000, minDistanceKm: 500),
  selfDrive: ModeRate(perVehicleKm: 4500, vehicleCapacity: 5),
);

final _daLat = Destination(
  id: 'da-lat',
  name: 'Đà Lạt',
  province: 'Lâm Đồng',
  description: '',
  coverImageUrl: '',
  suitableSeasons: const [Season.xuan],
  maxGuests: 20,
  avgPricePerPersonPerDay: 850000,
  rating: 4.6,
  reviewCount: 100,
  distancesKm: const {'hcm': 300, 'hanoi': 1400},
  unitPrices: const DestinationUnitPrices(
    hotelPerRoomPerNight: 600000,
    foodPerPersonPerDay: 300000,
    entertainmentPerPersonPerDay: 200000,
  ),
);

TripPlan _plan({
  TransportMode mode = TransportMode.bus,
  DepartureCity city = DepartureCity.hcm,
  int guests = 4,
  int days = 3,
}) {
  return TripPlan(
    destinationId: 'da-lat',
    departureCity: city,
    transportMode: mode,
    guests: guests,
    days: days,
  );
}

void main() {
  group('CostCalculator.estimate', () {
    test('chuyến 4 khách / 3 ngày / xe khách từ TP.HCM', () {
      final estimate = CostCalculator.estimate(
        plan: _plan(),
        destination: _daLat,
        rates: _rates,
      );

      // 2 đêm, 2 phòng (4 khách / 2 khách-phòng)
      expect(estimate.hotelCost, 2 * 600000 * 2); // 2.400.000
      expect(estimate.foodCost, 4 * 3 * 300000); // 3.600.000
      expect(estimate.entertainmentCost, 4 * 3 * 200000); // 2.400.000
      expect(estimate.transportCost, 2 * 300 * 700 * 4); // 1.680.000
      expect(estimate.total, 10080000);
      expect(estimate.perPerson, 2520000);
      expect(estimate.lines, hasLength(4));
    });

    test('đi trong ngày → không tính tiền khách sạn', () {
      final estimate = CostCalculator.estimate(
        plan: _plan(days: 1),
        destination: _daLat,
        rates: _rates,
      );
      expect(estimate.hotelCost, 0);
    });

    test('số khách lẻ → làm tròn số phòng lên', () {
      final estimate = CostCalculator.estimate(
        plan: _plan(guests: 5, days: 2),
        destination: _daLat,
        rates: _rates,
      );
      // 5 khách → 3 phòng, 1 đêm
      expect(estimate.hotelCost, 3 * 600000 * 1);
    });

    test('máy bay tính theo giá vé/người, khứ hồi', () {
      final estimate = CostCalculator.estimate(
        plan: _plan(mode: TransportMode.plane, city: DepartureCity.hanoi),
        destination: _daLat,
        rates: _rates,
      );
      expect(estimate.transportCost, 2 * 1200000 * 4);
    });

    test('tự lái: 6 khách / xe 5 chỗ → 2 xe', () {
      final estimate = CostCalculator.estimate(
        plan: _plan(mode: TransportMode.selfDrive, guests: 6),
        destination: _daLat,
        rates: _rates,
      );
      expect(estimate.transportCost, 2 * 300 * 4500 * 2);
    });

    test('perPerson làm tròn về bội số 1.000₫', () {
      final estimate = CostCalculator.estimate(
        plan: _plan(guests: 3, days: 2),
        destination: _daLat,
        rates: _rates,
      );
      expect(estimate.perPerson % 1000, 0);
    });
  });

  group('CostCalculator.planeAvailable', () {
    test('dưới 500km → không khả dụng', () {
      expect(
        CostCalculator.planeAvailable(
          destination: _daLat,
          from: DepartureCity.hcm,
          rates: _rates,
        ),
        isFalse,
      );
    });

    test('từ 500km trở lên → khả dụng', () {
      expect(
        CostCalculator.planeAvailable(
          destination: _daLat,
          from: DepartureCity.hanoi,
          rates: _rates,
        ),
        isTrue,
      );
    });
  });
}
