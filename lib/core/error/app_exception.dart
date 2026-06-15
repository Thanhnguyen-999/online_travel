/// Lỗi nghiệp vụ có thông điệp tiếng Việt hiển thị được cho người dùng.
sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => message;
}

class NotFoundException extends AppException {
  const NotFoundException([super.message = 'Không tìm thấy dữ liệu.']);
}

class NetworkException extends AppException {
  const NetworkException([super.message = 'Lỗi kết nối mạng.']);
}

class ValidationException extends AppException {
  const ValidationException(super.message);
}

class AuthException extends AppException {
  const AuthException(super.message);
}
