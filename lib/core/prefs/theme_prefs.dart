import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemePrefs {
  static const String _key = 'theme_mode';

  static Future<ThemeMode> getMode() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key); // null أول مرة

    return ThemeMode.values.firstWhere(
          (mode) => mode.name == saved,
      orElse: () => ThemeMode.light,
    );
  }

  static Future<void> saveMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, mode.name); // 'light' أو 'dark' أو 'system'
  }
}