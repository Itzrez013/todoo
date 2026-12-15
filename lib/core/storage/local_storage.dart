import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/home/models.dart';
import 'dart:convert';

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



static Future<void> saveActivities(List<Activity> activities) async {
  final prefs = await SharedPreferences.getInstance();

  final String encodedData = jsonEncode(
    activities.map((activity) => activity.toJson()).toList(),
  );

  await prefs.setString('activities', encodedData);
}


static Future<List<Activity>> loadActivities() async {
  final prefs = await SharedPreferences.getInstance();

  final String? encodedData = prefs.getString('activities');

  if (encodedData == null) {
    return [];
  }

  final List<dynamic> decodedData = jsonDecode(encodedData);

  return decodedData
      .map((item) => Activity.fromJson(item))
      .toList();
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
