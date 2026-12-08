// lib/features/clasificacion/providers/puntos_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../jornada/providers/partidos_provider.dart';
import '../../jornada/providers/pronosticos_provider.dart';
import '../puntuacion.dart';

// Estado derivado: se recalcula solo cuando cambian pronósticos o partidos
final puntosTotalesProvider = Provider<int>((ref) {
  final pronosticos = ref.watch(pronosticosProvider);
  final partidos = ref.watch(partidosJugadosProvider);

  int total = 0;
  for (final partido in partidos) {
    if (pronosticos.containsKey(partido.id)) {
      total += puntosDe(pronosticos[partido.id]!, partido);
    }
  }
  return total;
});
