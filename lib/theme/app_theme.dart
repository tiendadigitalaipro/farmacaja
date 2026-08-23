import 'package:flutter/material.dart';

/// Identidad "farmacéutica clínica": teal/verde azulado (confianza, salud)
/// con acento coral (alertas, urgencia de vencimiento) — distinta de
/// BarberFlow (dorado), ZYNC (cian), Mercado Logic Pro (terracota),
/// Nail Studio Pro (fucsia), Frutería Pro (naranja/verde) y Bodega Pro
/// (índigo/lima).
class AppColors {
  static const teal = Color(0xFF0EA5A0);
  static const tealDim = Color(0xFF0B7A76);
  static const coral = Color(0xFFFF6B6B);
  static const coralDim = Color(0xFFE85555);
  static const background = Color(0xFF0A1616);
  static const surface = Color(0xFF0F1F1E);
  static const surfaceLight = Color(0xFF16302E);
}

class AppTheme {
  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.teal,
        secondary: AppColors.coral,
        surface: AppColors.surface,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.teal,
        elevation: 0,
        centerTitle: false,
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: AppColors.surface,
      ),
      cardTheme: CardThemeData(
        color: AppColors.surfaceLight,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.teal,
        foregroundColor: Colors.white,
      ),
      fontFamily: 'Roboto',
    );
  }
}
