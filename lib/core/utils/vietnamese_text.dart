/// Bỏ dấu tiếng Việt để tìm kiếm không phân biệt dấu ("da lat" khớp "Đà Lạt").
abstract final class VietnameseText {
  static const _vietnamese =
      'àáạảãâầấậẩẫăằắặẳẵèéẹẻẽêềếệểễìíịỉĩòóọỏõôồốộổỗơờớợởỡùúụủũưừứựửữỳýỵỷỹđ'
      'ÀÁẠẢÃÂẦẤẬẨẪĂẰẮẶẲẴÈÉẸẺẼÊỀẾỆỂỄÌÍỊỈĨÒÓỌỎÕÔỒỐỘỔỖƠỜỚỢỞỠÙÚỤỦŨƯỪỨỰỬỮỲÝỴỶỸĐ';
  static const _latin =
      'aaaaaaaaaaaaaaaaaeeeeeeeeeeeiiiiiooooooooooooooooouuuuuuuuuuuyyyyyd'
      'AAAAAAAAAAAAAAAAAEEEEEEEEEEEIIIIIOOOOOOOOOOOOOOOOOUUUUUUUUUUUYYYYYD';

  static String removeDiacritics(String input) {
    final buffer = StringBuffer();
    for (final rune in input.runes) {
      final char = String.fromCharCode(rune);
      final index = _vietnamese.indexOf(char);
      buffer.write(index >= 0 ? _latin[index] : char);
    }
    return buffer.toString();
  }

  /// Chuẩn hóa cho so khớp tìm kiếm: thường hóa + bỏ dấu.
  static String normalize(String input) =>
      removeDiacritics(input.toLowerCase().trim());

  static bool matches(String haystack, String query) =>
      normalize(haystack).contains(normalize(query));
}
