import 'package:intl/intl.dart';

/// Định dạng tiền VND: 600000 → "600.000₫".
abstract final class CurrencyFormatter {
  static final NumberFormat _vnd = NumberFormat.currency(
    locale: 'vi_VN',
    symbol: '₫',
    decimalDigits: 0,
  );

  static String format(num amount) => _vnd.format(amount).trim();

  /// Dạng rút gọn cho card: 600000 → "600K₫", 1500000 → "1,5Tr₫".
  static String compact(num amount) {
    if (amount >= 1000000) {
      final tr = amount / 1000000;
      final text = tr == tr.roundToDouble()
          ? tr.toStringAsFixed(0)
          : tr.toStringAsFixed(1).replaceAll('.', ',');
      return '${text}Tr₫';
    }
    if (amount >= 1000) {
      return '${(amount / 1000).round()}K₫';
    }
    return '$amount₫';
  }
}
