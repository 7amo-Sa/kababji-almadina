import 'package:flutter/material.dart';

class AppTheme {
  static const Color background = Color(0xFFFAF6F0);
  static const Color cardBackground = Colors.white;
  static const Color cardBorder = Color(0xFFE9DFD3);

  static const Color charcoalDark = Color(0xFF1A120E);
  static const Color charcoalWarm = Color(0xFF2D1E17);

  static const Color emberPrimary = Color(0xFFC84B1F);
  static const Color emberSoft = Color(0xFFFFEFE8);
  static const Color goldAccent = Color(0xFFD99B26);
  static const Color goldSoft = Color(0xFFFFF7E3);

  static const Color textPrimary = Color(0xFF1F1713);
  static const Color textSecondary = Color(0xFF6B5D54);

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Cairo',
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: emberPrimary,
        primary: emberPrimary,
        secondary: goldAccent,
        surface: cardBackground,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: charcoalDark,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: cardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: emberPrimary, width: 1.5),
        ),
      ),
    );
  }
}

