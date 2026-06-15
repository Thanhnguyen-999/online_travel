import 'package:intl/intl.dart';

abstract final class DateFormatter {
  static final DateFormat _dmy = DateFormat('dd/MM/yyyy');

  static String dmy(DateTime date) => _dmy.format(date);

  /// "3 ngày trước", "2 giờ trước"... cho danh sách review.
  static String relative(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inDays >= 365) return '${diff.inDays ~/ 365} năm trước';
    if (diff.inDays >= 30) return '${diff.inDays ~/ 30} tháng trước';
    if (diff.inDays >= 1) return '${diff.inDays} ngày trước';
    if (diff.inHours >= 1) return '${diff.inHours} giờ trước';
    if (diff.inMinutes >= 1) return '${diff.inMinutes} phút trước';
    return 'Vừa xong';
  }

  /// 420 phút → "7 giờ", 90 → "1 giờ 30 phút".
  static String duration(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (h == 0) return '$m phút';
    if (m == 0) return '$h giờ';
    return '$h giờ $m phút';
  }
}
