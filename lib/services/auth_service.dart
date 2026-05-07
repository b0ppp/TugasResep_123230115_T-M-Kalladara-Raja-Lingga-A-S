import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const _keyUsers = 'users';
  static const _keyLoggedIn = 'is_logged_in';
  static const _keyCurrentUser = 'current_user';

  // register
  static Future<bool> register(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final existingUsers = prefs.getStringList(_keyUsers) ?? [];

    for (final u in existingUsers) {
      if (u.split('|')[0] == username) return false;
    }

    existingUsers.add('$username|$password');
    await prefs.setStringList(_keyUsers, existingUsers);
    return true;
  }

  // login 
  static Future<bool> login(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final existingUsers = prefs.getStringList(_keyUsers) ?? [];

    for (final u in existingUsers) {
      final parts = u.split('|');
      if (parts.length == 2 && parts[0] == username && parts[1] == password) {
        await prefs.setBool(_keyLoggedIn, true);
        await prefs.setString(_keyCurrentUser, username);
        return true;
      }
    }
    return false;
  }

  // ogout
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyLoggedIn, false);
    await prefs.remove(_keyCurrentUser);
  }

  // cek login
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyLoggedIn) ?? false;
  }

  /// get username login
  static Future<String?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyCurrentUser);
  }
}
