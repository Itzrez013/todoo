import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  LocalStorage._();

  static late SharedPreferences _preferences;
  static final ValueNotifier<bool> darkModeNotifier = ValueNotifier(false);

  // Initialize storage
  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
    darkModeNotifier.value = _preferences.getBool('dark_mode') ?? false;
  }

  // User Name
  static String? get userName {
    return _preferences.getString('user_name');
  }

  static Future<bool> setUserName(String name) {
    return _preferences.setString('user_name', name);
  }

  // Onboarding Status
  static bool get onboardingCompleted {
    return _preferences.getBool('onboarding_completed') ?? false;
  }

  static Future<bool> setOnboardingCompleted(bool value) {
    return _preferences.setBool('onboarding_completed', value);
  }

  static bool get darkMode {
    return darkModeNotifier.value;
  }

  static Future<bool> setDarkMode(bool value) async {
    final saved = await _preferences.setBool('dark_mode', value);
    if (saved) {
      darkModeNotifier.value = value;
    }
    return saved;
  }

  // Clear Storage
  static Future<bool> clear() async {
    final cleared = await _preferences.clear();
    if (cleared) {
      darkModeNotifier.value = false;
    }
    return cleared;
  }
}
