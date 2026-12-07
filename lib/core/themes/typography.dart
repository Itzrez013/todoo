
import 'package:flutter/material.dart';

class AppTypography {
  AppTypography._();

  static const String fontFamily = 'BalooBhaijaan2';

  static TextStyle _style({
    required double fontSize,
    required FontWeight fontWeight,
    double height = 1.5,
    Color? color,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
      letterSpacing: 0,
      color: color,
    );
  }

  static final TextTheme textTheme = TextTheme(

    // Display
    displayLarge: _style(
      fontSize: 40,
      fontWeight: FontWeight.w800,
      height: 1.4,
    ),

    displayMedium: _style(
      fontSize: 36,
      fontWeight: FontWeight.w700,
      height: 1.4,
    ),

    displaySmall: _style(
      fontSize: 32,
      fontWeight: FontWeight.w700,
      height: 1.4,
    ),

    // Headlines
    headlineLarge: _style(
      fontSize: 28,
      fontWeight: FontWeight.w700,
    ),

    headlineMedium: _style(
      fontSize: 24,
      fontWeight: FontWeight.w700,
    ),

    headlineSmall: _style(
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),

    // Titles
    titleLarge: _style(
      fontSize: 20,
      fontWeight: FontWeight.w700,
    ),

    titleMedium: _style(
      fontSize: 16,
      fontWeight: FontWeight.w600,
    ),

    titleSmall: _style(
      fontSize: 14,
      fontWeight: FontWeight.w600,
    ),

    // Body
    bodyLarge: _style(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 1.8,
    ),

    bodyMedium: _style(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.8,
    ),

    bodySmall: _style(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.7,
    ),

    // Labels
    labelLarge: _style(
      fontSize: 14,
      fontWeight: FontWeight.w700,
    ),

    labelMedium: _style(
      fontSize: 12,
      fontWeight: FontWeight.w600,
    ),

    labelSmall: _style(
      fontSize: 11,
      fontWeight: FontWeight.w500,
    ),
  );
}