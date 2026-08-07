import 'package:flutter/material.dart';

/// Paleta de Icesi Beats.
///
/// Este archivo ya está listo. No necesitas modificarlo.
class AppColors {
  static const fondo = Color(0xFF121212);
  static const superficie = Color(0xFF1E1E1E);
  static const campo = Color(0xFF2A2A2A);
  static const verde = Color(0xFF1DB954);
  static const borde = Color(0xFF3E3E3E);
  static const textoPrincipal = Color(0xFFFFFFFF);
  static const textoSecundario = Color(0xFFB3B3B3);
}

ThemeData construirTema() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.fondo,
    fontFamily: 'Roboto',
    colorScheme: const ColorScheme.dark(
      primary: AppColors.verde,
      onPrimary: Colors.black,
      surface: AppColors.fondo,
      onSurface: AppColors.textoPrincipal,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.fondo,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: AppColors.textoPrincipal),
      titleTextStyle: TextStyle(
        color: AppColors.textoPrincipal,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}
