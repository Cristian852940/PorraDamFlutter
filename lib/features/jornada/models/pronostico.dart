// lib/features/jornada/models/pronostico.dart
class Pronostico {
  const Pronostico({
    required this.partidoId,
    required this.local,
    required this.visitante,
  });

  final int partidoId;
  final int local; // goles que pronosticas al equipo local
  final int visitante; // goles que pronosticas al visitante
}
