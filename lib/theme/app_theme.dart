import 'package:flutter/material.dart';

/// One place for all colors and spacing, so the whole app looks the same.
class AppTheme {
  static const Color primary = Color(0xFF1A9FFF);
  static const Color navy = Color(0xFF1B2838);
  static const Color darkBackground = Color(0xFF12151B);

  // Spacing used everywhere
  static const double padding = 16;
  static const double radius = 14;

  static final ThemeData light = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: const Color(0xFFF1F4F8),
    appBarTheme: const AppBarTheme(
      backgroundColor: navy,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
  );

  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.dark,
    ).copyWith(surface: navy),
    scaffoldBackgroundColor: darkBackground,
    appBarTheme: const AppBarTheme(
      backgroundColor: navy,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
  );
}
