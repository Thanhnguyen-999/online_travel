/// Một mục trong lịch trình chuyến đi do người dùng tự thêm.
class ScheduleItem {
  const ScheduleItem({
    required this.id,
    required this.dateTime,
    required this.place,
    required this.cost,
    required this.serviceType,
    this.serviceId,
    this.serviceName,
    this.serviceImageUrl,
  });

  final String id;
  final DateTime dateTime; // ngày + giờ
  final String place; // đi chơi ở đâu
  final int cost; // chi phí (VND)
  final String serviceType; // "dịch vụ là gì"
  final String? serviceId; // dịch vụ đã chọn (kèm hình ảnh)
  final String? serviceName;
  final String? serviceImageUrl;

  ScheduleItem copyWith({
    DateTime? dateTime,
    String? place,
    int? cost,
    String? serviceType,
    String? serviceId,
    String? serviceName,
    String? serviceImageUrl,
  }) =>
      ScheduleItem(
        id: id,
        dateTime: dateTime ?? this.dateTime,
        place: place ?? this.place,
        cost: cost ?? this.cost,
        serviceType: serviceType ?? this.serviceType,
        serviceId: serviceId ?? this.serviceId,
        serviceName: serviceName ?? this.serviceName,
        serviceImageUrl: serviceImageUrl ?? this.serviceImageUrl,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'dateTime': dateTime.toIso8601String(),
        'place': place,
        'cost': cost,
        'serviceType': serviceType,
        'serviceId': serviceId,
        'serviceName': serviceName,
        'serviceImageUrl': serviceImageUrl,
      };

  factory ScheduleItem.fromJson(Map<String, dynamic> json) => ScheduleItem(
        id: json['id'] as String,
        dateTime: DateTime.parse(json['dateTime'] as String),
        place: json['place'] as String? ?? '',
        cost: (json['cost'] as num?)?.toInt() ?? 0,
        serviceType: json['serviceType'] as String? ?? '',
        serviceId: json['serviceId'] as String?,
        serviceName: json['serviceName'] as String?,
        serviceImageUrl: json['serviceImageUrl'] as String?,
      );
}
