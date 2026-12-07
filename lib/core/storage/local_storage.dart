
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  LocalStorage._();

  static late SharedPreferences _preferences;

  // Initialize storage
  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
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

  // Clear Storage
  static Future<bool> clear() async {
    return _preferences.clear();
  }
}