import 'package:shared_preferences/shared_preferences.dart';

class LocalePrefs {
  static const String _key = 'locale';

  static Future<String> getCode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_key) ?? 'ar';
  }

  static Future<void> saveCode(String code) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, code);
  }
}
