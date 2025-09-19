import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Quản lý đăng nhập/đăng xuất, lưu trong SharedPreferences.
/// Expose [isLoggedInListenable] để UI theo dõi thay đổi.
class AuthService {
  AuthService(this._prefs) {
    _isLoggedIn.value = _prefs.getBool(_key) ?? false;
  }

  final SharedPreferences _prefs;
  static const _key = 'logged_in';

  final ValueNotifier<bool> _isLoggedIn = ValueNotifier(false);
  ValueListenable<bool> get isLoggedInListenable => _isLoggedIn;
  bool get isLoggedIn => _isLoggedIn.value;

  Future<void> login({required String email, required String password}) async {
    // Demo: chỉ giả lập
    await Future.delayed(const Duration(milliseconds: 600));
    _isLoggedIn.value = true;
    await _prefs.setBool(_key, true);
  }

  Future<void> logout() async {
    _isLoggedIn.value = false;
    await _prefs.setBool(_key, false);
  }
}
