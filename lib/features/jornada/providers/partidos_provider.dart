// lib/features/jornada/providers/partidos_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/partidos_local.dart';
import '../models/partido.dart';

// Los partidos los usan varias pantallas (resultados, clasificación,
// barra de puntos): se cargan una vez y se comparten.
final partidosProvider = FutureProvider<List<Partido>>((ref) {
  return cargarPartidos();
});

// Solo los partidos que ya tienen resultado (lista vacía mientras carga)
final partidosJugadosProvider = Provider<List<Partido>>((ref) {
  final asincrono = ref.watch(partidosProvider);
  final todos = asincrono.value;
  final jugados = <Partido>[];

  if (todos != null) {
    for (final p in todos) {
      if (p.jugado) {
        jugados.add(p);
      }
    }
  }
  return jugados;
});
