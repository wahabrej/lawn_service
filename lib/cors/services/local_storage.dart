import 'package:shared_preferences/shared_preferences.dart';

class sessionIDStorage {
  static const _key = "token";  // The key used to store the session ID

  // Save session ID (token) to SharedPreferences
  Future<void> saveID(String sessionId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, sessionId);  // Save the session ID
  }

  // Get session ID from SharedPreferences
  Future<String?> get() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_key);  // Retrieve the session ID
  }

  // Remove session ID from SharedPreferences
  Future<void> remove() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);  // Remove the session ID
  }
}
