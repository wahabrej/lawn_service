import 'package:shared_preferences/shared_preferences.dart';

class UserNameStorage {
  static const _key = "userName";

  Future<void> saveUserName(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, userId);
  }

  Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_key);
  }

  Future<void> clearUserName() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
