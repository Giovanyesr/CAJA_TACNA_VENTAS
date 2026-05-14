import 'package:flutter/material.dart';

class AppColors {
  // Rojo Institucional
  static const Color primaryRed = Color(0xFFC62828);
  
  // Paleta "Oficial de Crédito" (Diferenciada y Ejecutiva)
  static const Color midnightBlue = Color(0xFF102027); // Azul muy oscuro/negro
  static const Color deepSurface = Color(0xFF263238); // Gris azulado oscuro
  static const Color accentGold = Color(0xFFFFB300);  // Toque dorado para resaltar estatus
  static const Color textLight = Color(0xFFECEFF1);
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.midnightBlue,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryRed,
        secondary: AppColors.accentGold,
        surface: AppColors.deepSurface,
        onSurface: AppColors.textLight,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.midnightBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryRed,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.deepSurface,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
