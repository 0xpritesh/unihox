import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _keyName = "name";
  static const String _keyEmail = "email";
  static const String _keyPassword = "password";

  static Future<void> saveUser({required String name, required String email, required String password}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyName, name);
    await prefs.setString(_keyEmail, email);
    await prefs.setString(_keyPassword, password);
  }

  static Future<Map<String, String>> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString(_keyName) ?? "";
    final email = prefs.getString(_keyEmail) ?? "";
    final password = prefs.getString(_keyPassword) ?? "";

    if (email.isEmpty || password.isEmpty) {
      return {};
    }
    return {"name": name, "email": email, "password": password};
  }

  static Future<void> clearUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
