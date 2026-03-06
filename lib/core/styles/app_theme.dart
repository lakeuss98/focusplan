import 'package:flutter/material.dart';

class AppTheme {
  // --- COULEURS PERSONNALISÉES (Optionnel : pour réutilisation) ---
  static const Color _primaryBlue = Color(0xFF2196F3);
  static const Color _darkBackground = Color(0xFF121212);
  static const Color _darkSurface = Color(0xFF1E1E1E);
  static const Color _custumColor = Color(0XFFAABB);
  // --- CONFIGURATION DU THÈME CLAIR ---
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _primaryBlue,
      brightness: Brightness.light,
      primary: _primaryBlue,
      surface: Colors.white,
      onSurface: Colors.black87,
      error: const Color(0xFFB00020),
    ),
    // Tu peux aussi personnaliser tes styles de texte ici
    appBarTheme: const AppBarTheme(
      backgroundColor: _primaryBlue,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
  );

  // --- CONFIGURATION DU THÈME SOMBRE ---
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _primaryBlue,
      brightness: Brightness.dark,
      primary: _primaryBlue,
      surface: _darkSurface,
      background: _darkBackground,
      onSurface: Colors.white,
      error: const Color(0xFFCF6679),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: _darkSurface,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
  );
}
