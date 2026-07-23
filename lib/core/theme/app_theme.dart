import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color accent = Color(0xFF2F6FED);
  static const Color success = Color(0xFF1FAE6A);

  // Dark
  static const Color darkBg = Color(0xFF0B0F19);
  static const Color darkSurface = Color(0xFF12172A);
  static const Color darkBorder = Color(0xFF232B44);
  static const Color darkText = Color(0xFFF3F5FB);

  // Light
  static const Color lightBg = Color(0xFFFFFFFF);
  static const Color lightSurface = Color(0xFFF7F8FA);
  static const Color lightBorder = Color(0xFFE4E7EC);
  static const Color lightText = Color(0xFF0B0F19);

  static ThemeData dark() {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: darkBg,
      colorScheme: base.colorScheme.copyWith(
        primary: accent,
        surface: darkSurface,
        onSurface: darkText,
      ),
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: darkText,
        displayColor: darkText,
      ),
      cardTheme: CardThemeData(
        color: darkSurface,
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: darkBorder),
          borderRadius: BorderRadius.circular(14),
        ),
        elevation: 0,
      ),
      dividerColor: darkBorder,
    );
  }

  static ThemeData light() {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: lightBg,
      colorScheme: base.colorScheme.copyWith(
        primary: accent,
        surface: lightSurface,
        onSurface: lightText,
      ),
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: lightText,
        displayColor: lightText,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: lightBorder),
          borderRadius: BorderRadius.circular(14),
        ),
        elevation: 0,
      ),
      dividerColor: lightBorder,
    );
  }
}
