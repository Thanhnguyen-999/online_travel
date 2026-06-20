import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Khóa lưu trữ cục bộ — gom một chỗ tránh trùng/typo.
abstract final class StorageKeys {
  static const users = 'users'; // danh sách tài khoản đã đăng ký (mock)
  static const sessionUserId = 'session_user_id';
  static const localReviews = 'local_reviews'; // review user tự đăng
  static const coinTransactions = 'coin_transactions'; // mọi giao dịch xu
  static const onboardingSeen = 'onboarding_seen'; // đã xem onboarding chưa
  static const scheduleItems = 'schedule_items'; // lịch trình user tự thêm
}

/// Wrapper SharedPreferences: đọc/ghi JSON list — nơi duy nhất đụng prefs.
class LocalStorage {
  LocalStorage(this._prefs);

  final SharedPreferences _prefs;

  String? getString(String key) => _prefs.getString(key);

  Future<void> setString(String key, String value) =>
      _prefs.setString(key, value);

  bool getBool(String key) => _prefs.getBool(key) ?? false;

  Future<void> setBool(String key, bool value) => _prefs.setBool(key, value);

  Future<void> remove(String key) async {
    await _prefs.remove(key);
  }

  List<Map<String, dynamic>> getJsonList(String key) {
    final raw = _prefs.getString(key);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.cast<Map<String, dynamic>>();
  }

  Future<void> setJsonList(String key, List<Map<String, dynamic>> value) =>
      _prefs.setString(key, jsonEncode(value));
}
