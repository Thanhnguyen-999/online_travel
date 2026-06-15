import 'package:flutter_test/flutter_test.dart';
import 'package:online_travel/features/destinations/data/repositories/destination_repository_impl.dart';
import 'package:online_travel/features/destinations/domain/models/destination.dart';
import 'package:online_travel/features/destinations/domain/models/destination_filter.dart';
import 'package:online_travel/features/destinations/domain/models/season.dart';

Destination _dest({
  required String id,
  required String name,
  String province = 'Tỉnh A',
  List<Season> seasons = const [Season.ha],
  int maxGuests = 10,
  int price = 500000,
  List<String> tags = const [],
}) {
  return Destination(
    id: id,
    name: name,
    province: province,
    description: '',
    coverImageUrl: '',
    suitableSeasons: seasons,
    maxGuests: maxGuests,
    avgPricePerPersonPerDay: price,
    rating: 4.5,
    reviewCount: 10,
    tags: tags,
    unitPrices: const DestinationUnitPrices(
      hotelPerRoomPerNight: 600000,
      foodPerPersonPerDay: 300000,
      entertainmentPerPersonPerDay: 200000,
    ),
  );
}

void main() {
  final all = [
    _dest(
      id: 'da-lat',
      name: 'Đà Lạt',
      province: 'Lâm Đồng',
      seasons: [Season.xuan, Season.dong],
      maxGuests: 20,
      price: 850000,
      tags: ['săn mây'],
    ),
    _dest(
      id: 'phu-quoc',
      name: 'Phú Quốc',
      province: 'Kiên Giang',
      seasons: [Season.ha],
      maxGuests: 10,
      price: 1500000,
    ),
    _dest(
      id: 'ninh-binh',
      name: 'Ninh Bình',
      seasons: [Season.thu],
      maxGuests: 30,
      price: 400000,
    ),
  ];

  group('applyFilter', () {
    test('không có bộ lọc → trả về tất cả', () {
      final result = DestinationRepositoryImpl.applyFilter(
        all,
        const DestinationFilter(),
      );
      expect(result.length, 3);
    });

    test('tìm theo tên không dấu, không phân biệt hoa thường', () {
      final result = DestinationRepositoryImpl.applyFilter(
        all,
        const DestinationFilter(query: 'da lat'),
      );
      expect(result.map((d) => d.id), ['da-lat']);
    });

    test('tìm theo tỉnh và theo tag', () {
      expect(
        DestinationRepositoryImpl.applyFilter(
          all,
          const DestinationFilter(query: 'kien giang'),
        ).map((d) => d.id),
        ['phu-quoc'],
      );
      expect(
        DestinationRepositoryImpl.applyFilter(
          all,
          const DestinationFilter(query: 'săn mây'),
        ).map((d) => d.id),
        ['da-lat'],
      );
    });

    test('lọc theo mùa', () {
      final result = DestinationRepositoryImpl.applyFilter(
        all,
        const DestinationFilter(season: Season.dong),
      );
      expect(result.map((d) => d.id), ['da-lat']);
    });

    test('lọc theo số khách: loại điểm đến có maxGuests nhỏ hơn', () {
      final result = DestinationRepositoryImpl.applyFilter(
        all,
        const DestinationFilter(guests: 15),
      );
      expect(result.map((d) => d.id), ['da-lat', 'ninh-binh']);
    });

    test('lọc theo khoảng giá', () {
      final result = DestinationRepositoryImpl.applyFilter(
        all,
        const DestinationFilter(minPrice: 500000, maxPrice: 1000000),
      );
      expect(result.map((d) => d.id), ['da-lat']);
    });

    test('kết hợp nhiều tiêu chí', () {
      final result = DestinationRepositoryImpl.applyFilter(
        all,
        const DestinationFilter(
          query: 'lat',
          season: Season.xuan,
          guests: 10,
          maxPrice: 900000,
        ),
      );
      expect(result.map((d) => d.id), ['da-lat']);
    });
  });
}
