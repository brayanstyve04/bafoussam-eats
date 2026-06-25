import 'package:flutter/material.dart';

class BafoussAmTheme {
  // Colors from the maquettes
  static const Color primary = Color(0xFF9e3e00);
  static const Color secondary = Color(0xFF8f4d0b);
  static const Color tertiary = Color(0xFF765700);
  static const Color background = Color(0xFFFFF8F5);
  static const Color surface = Color(0xFFFFF8F5);
  static const Color surfaceContainer = Color(0xFFFFEADE);
  static const Color onSurface = Color(0xFF2e1503);
  static const Color onSurfaceVariant = Color(0xFF584238);
  static const Color outline = Color(0xFF8c7166);
  static const Color outlineVariant = Color(0xFFE0C0B2);
  static const Color error = Color(0xFFba1a1a);
  static const Color errorContainer = Color(0xFFffdad6);
  static const Color secondaryContainer = Color(0xFFfea861);
  static const Color primaryContainer = Color(0xFFC64F00);

  static const TextStyle h1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: onSurface,
    fontFamily: 'Noto Serif',
  );

  static const TextStyle h2 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: onSurface,
    fontFamily: 'Work Sans',
  );

  static const TextStyle body = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: onSurface,
    fontFamily: 'Work Sans',
  );

  static const TextStyle labelCaps = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 2,
    color: onSurface,
    fontFamily: 'Work Sans',
  );

  static const TextStyle price = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: primary,
    fontFamily: 'Work Sans',
  );
}
