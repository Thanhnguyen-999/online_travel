import '../../destinations/domain/models/destination.dart';

/// Dữ liệu đặt chỗ tạm (state cục bộ) — truyền qua các bước Confirm → Payment
/// → Review → Confirmed bằng `extra` của go_router.
class BookingDraft {
  BookingDraft({
    required this.destination,
    required this.checkIn,
    required this.checkOut,
    this.guests = 2,
    this.rooms = 1,
  });

  final Destination destination;
  final DateTime checkIn;
  final DateTime checkOut;
  final int guests;
  final int rooms;

  int get nights => checkOut.difference(checkIn).inDays.clamp(1, 365);
  int get pricePerDay => destination.avgPricePerPersonPerDay;
  int get subtotal => pricePerDay * nights * rooms;
  int get tax => (subtotal * 0.01).round();
  int get total => subtotal + tax;

  BookingDraft copyWith({
    DateTime? checkIn,
    DateTime? checkOut,
    int? guests,
    int? rooms,
  }) =>
      BookingDraft(
        destination: destination,
        checkIn: checkIn ?? this.checkIn,
        checkOut: checkOut ?? this.checkOut,
        guests: guests ?? this.guests,
        rooms: rooms ?? this.rooms,
      );

  static BookingDraft initial(Destination destination) {
    final now = DateTime.now();
    final checkIn = DateTime(now.year, now.month, now.day);
    return BookingDraft(
      destination: destination,
      checkIn: checkIn,
      checkOut: checkIn.add(const Duration(days: 3)),
    );
  }
}
