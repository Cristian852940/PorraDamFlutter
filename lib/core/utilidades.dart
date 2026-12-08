// lib/core/utilidades.dart
import 'package:flutter/material.dart';

const List<Color> _paleta = [
  Color(0xFFC62828),
  Color(0xFF1565C0),
  Color(0xFF2E7D32),
  Color(0xFFEF6C00),
  Color(0xFF6A1B9A),
  Color(0xFF00838F),
  Color(0xFFAD1457),
  Color(0xFF4E342E),
];

// Color estable para un texto (el mismo nombre siempre da el mismo color)
Color colorDe(String texto) {
  int suma = 0;
  for (int i = 0; i < texto.length; i++) {
    suma += texto.codeUnitAt(i);
  }
  return _paleta[suma % _paleta.length];
}

// Iniciales de un nombre: "Real Madrid" -> "RM", "Betis" -> "BE"
String inicialesDe(String nombre) {
  final limpio = nombre.trim();
  final palabras = limpio.split(' ');
  String resultado = '';

  for (final palabra in palabras) {
    if (palabra.isNotEmpty && resultado.length < 2) {
      resultado += palabra[0].toUpperCase();
    }
  }

  if (resultado.length < 2 && limpio.length >= 2) {
    resultado = limpio.substring(0, 2).toUpperCase();
  }
  return resultado;
}
