// lib/core/tema.dart
import 'package:flutter/material.dart';

class Tema {
  static const Color fondoOscuro = Color(0xFF2C4A4E);
  static const Color verde = Color(0xFF1E8E5F);
  static const Color verdeClaro = Color(0xFFDDF3E7);
  static const Color turquesa = Color(0xFF39D3A5);
  static const Color texto = Color(0xFF1C2B30);
  static const Color gris = Color(0xFF6B7A80);
  static const Color fondoPagina = Color(0xFFF2F5F6);
  static const Color borde = Color(0xFFDDE3E6);

  static ThemeData claro() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: verde),
      scaffoldBackgroundColor: fondoPagina,
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: verdeClaro,
      ),
    );
  }
}
