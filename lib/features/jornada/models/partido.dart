// lib/features/jornada/models/partido.dart
class Partido {
  const Partido({
    required this.id,
    required this.jornada,
    required this.local,
    required this.visitante,
    this.golesLocal, // null mientras no se ha jugado
    this.golesVisitante,
  });

  final int id;
  final int jornada;
  final String local;
  final String visitante;
  final int? golesLocal;
  final int? golesVisitante;

  bool get jugado => golesLocal != null && golesVisitante != null;

  factory Partido.fromJson(Map<String, dynamic> json) => Partido(
        id: json['id'] as int,
        jornada: json['jornada'] as int,
        local: json['local'] as String,
        visitante: json['visitante'] as String,
        golesLocal: json['golesLocal'] as int?, // puede venir null
        golesVisitante: json['golesVisitante'] as int?,
      );
}
