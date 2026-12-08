// lib/features/jornada/data/partidos_local.dart
import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/partido.dart';

// Lee los partidos del JSON de assets. La raíz es un mapa y la lista
// está en datos['partidos'] (mismo formato que liga_db.json).
Future<List<Partido>> cargarPartidos() async {
  final texto = await rootBundle.loadString('assets/datos/partidos.json');
  final datos = jsonDecode(texto) as Map<String, dynamic>;
  final lista = datos['partidos'] as List;

  return lista
      .map((e) => Partido.fromJson(e as Map<String, dynamic>))
      .toList();
}
