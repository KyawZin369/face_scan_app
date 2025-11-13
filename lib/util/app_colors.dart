import 'package:flutter/material.dart';

/// Application color palette
/// Main color: Blue with compatible colors
class AppColors {
  // Private constructor to prevent instantiation
  AppColors._();

  // Primary Blue Colors
  static const Color primaryBlue = Color.fromARGB(255, 0, 126, 228); // Material Blue 500
  static const Color primaryBlueLight = Color.fromARGB(255, 10, 120, 210); // Material Blue 300
  static const Color primaryBlueDark = Color(0xFF1976D2); // Material Blue 700
  static const Color primaryBlueAccent = Color(0xFF448AFF); // Material Blue A200

  // Secondary Colors (Compatible with Blue)
  static const Color secondaryTeal = Color(0xFF009688); // Teal 500
  static const Color secondaryTealLight = Color(0xFF4DB6AC); // Teal 300
  static const Color secondaryTealDark = Color(0xFF00695C); // Teal 700

  // Accent Colors
  static const Color accentCyan = Color(0xFF00BCD4); // Cyan 500
  static const Color accentIndigo = Color(0xFF3F51B5); // Indigo 500
  static const Color accentPurple = Color(0xFF9C27B0); // Purple 500

  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color greyLight = Color(0xFFE0E0E0);
  static const Color greyDark = Color(0xFF616161);
  static const Color greyVeryLight = Color(0xFFF5F5F5);

  // Semantic Colors
  static const Color success = Color(0xFF4CAF50); // Green 500
  static const Color successLight = Color(0xFF81C784); // Green 300
  static const Color warning = Color(0xFFFF9800); // Orange 500
  static const Color warningLight = Color(0xFFFFB74D); // Orange 300
  static const Color error = Color(0xFFF44336); // Red 500
  static const Color errorLight = Color(0xFFE57373); // Red 300
  static const Color info = Color(0xFF2196F3); // Blue 500

  // Background Colors
  static const Color backgroundLight = Color(0xFFFAFAFA);
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E1E1E);

  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textDisabled = Color(0xFFBDBDBD);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFB0B0B0);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      primaryBlue,
      primaryBlueAccent,
      accentCyan,
    ],
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      secondaryTeal,
      primaryBlue,
    ],
  );

  // Shadow Colors
  static Color shadowLight = Colors.black.withOpacity(0.1);
  static Color shadowMedium = Colors.black.withOpacity(0.2);
  static Color shadowDark = Colors.black.withOpacity(0.3);
}

