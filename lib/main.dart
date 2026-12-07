import 'package:flutter/material.dart';
import 'package:todoo/features/onboarding/screens.dart';
import 'core/themes/app_theme.dart';

void main() {
  runApp(
    MaterialApp(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      home: OnBoard1(),
    )
  );
}