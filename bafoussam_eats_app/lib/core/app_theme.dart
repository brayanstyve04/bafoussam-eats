import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF9e3e00);
  static const Color background = Color(0xFFFFF8F5);
  static const Color surface = Color(0xFFFFF8F5);
  static const Color onSurface = Color(0xFF2e1503);
  static const Color onSurfaceVariant = Color(0xFF584238);
  static const Color outlineVariant = Color(0xFFE0C0B2);
  static const Color secondaryContainer = Color(0xFFfea861);

  static ThemeData buildTheme() {
    final colorScheme = ColorScheme.fromSeed(seedColor: primary);

    return ThemeData(
      colorScheme: colorScheme,
      useMaterial3: true,
      textTheme: ThemeData(useMaterial3: true).textTheme,
      scaffoldBackgroundColor: background,
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: onSurface,
        elevation: 0,
      ),
    );
  }
}
