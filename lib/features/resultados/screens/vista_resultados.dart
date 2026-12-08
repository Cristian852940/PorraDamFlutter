// lib/features/resultados/screens/vista_resultados.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/tema.dart';
import '../../../core/utilidades.dart';
import '../../../core/widgets/avatar_circular.dart';
import '../../../core/widgets/selector_pildora.dart';
import '../../clasificacion/puntuacion.dart';
import '../../jornada/models/partido.dart';
import '../../jornada/models/pronostico.dart';
import '../../jornada/providers/partidos_provider.dart';
import '../../jornada/providers/pronosticos_provider.dart';

class VistaResultados extends ConsumerWidget {
  const VistaResultados({super.key});

  static const int jornadaActual = 1;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final partidosAsync = ref.watch(partidosProvider);
    final pronosticos = ref.watch(pronosticosProvider);

    return partidosAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => const Center(
        child: Text('No se pudieron cargar los partidos'),
      ),
      data: (lista) {
        // Solo los partidos jugados de la jornada
        final jugados = <Partido>[];
        for (final p in lista) {
          if (p.jornada == jornadaActual && p.jugado) {
            jugados.add(p);
          }
        }

        int totalJornada = 0;
        for (final p in jugados) {
          if (pronosticos.containsKey(p.id)) {
            totalJornada += puntosDe(pronosticos[p.id]!, p);
          }
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Resultados',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: Tema.texto,
                    ),
                  ),
                ),
                const SelectorPildora(texto: 'Jornada $jornadaActual'),
              ],
            ),
            const SizedBox(height: 4),
            const Text(
              'Resultados oficiales y puntos obtenidos',
              style: TextStyle(color: Tema.gris, fontSize: 13),
            ),
            const SizedBox(height: 14),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  for (int i = 0; i < jugados.length; i++) ...[
                    _FilaResultado(
                      partido: jugados[i],
                      pronostico: pronosticos[jugados[i].id],
                    ),
                    if (i < jugados.length - 1)
                      const Divider(
                        height: 1,
                        indent: 14,
                        endIndent: 14,
                        color: Tema.borde,
                      ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: Tema.verdeClaro,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.star, color: Color(0xFFE5A700)),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Total jornada',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Tema.texto,
                      ),
                    ),
                  ),
                  Text(
                    '+$totalJornada pts',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 17,
                      color: Tema.verde,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _FilaResultado extends StatelessWidget {
  const _FilaResultado({required this.partido, required this.pronostico});

  final Partido partido;
  final Pronostico? pronostico;

  @override
  Widget build(BuildContext context) {
    final p = pronostico;
    int puntos = 0;
    String textoPorra = 'Sin pronóstico';
    if (p != null) {
      puntos = puntosDe(p, partido);
      textoPorra = 'Tu porra: ${p.local} - ${p.visitante}';
    }

    Color fondoPuntos;
    Color tintaPuntos;
    if (puntos == 8) {
      fondoPuntos = Tema.verdeClaro;
      tintaPuntos = Tema.verde;
    } else if (puntos > 0) {
      fondoPuntos = const Color(0xFFE6EBEE);
      tintaPuntos = Tema.texto;
    } else {
      fondoPuntos = const Color(0xFFFCE4E4);
      tintaPuntos = const Color(0xFFD32F2F);
    }

    return Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _EquipoConGoles(
                  nombre: partido.local,
                  goles: partido.golesLocal!,
                ),
                const SizedBox(height: 8),
                _EquipoConGoles(
                  nombre: partido.visitante,
                  goles: partido.golesVisitante!,
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: p == null ? const Color(0xFFE6EBEE) : Tema.verdeClaro,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    textoPorra,
                    style: TextStyle(
                      fontSize: 11,
                      color: p == null ? Tema.gris : Tema.verde,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 56,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: fondoPuntos,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              puntos > 0 ? '+$puntos' : '0',
              style: TextStyle(
                color: tintaPuntos,
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EquipoConGoles extends StatelessWidget {
  const _EquipoConGoles({required this.nombre, required this.goles});

  final String nombre;
  final int goles;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AvatarCircular(
          texto: inicialesDe(nombre),
          color: colorDe(nombre),
          radio: 13,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            nombre,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: Tema.texto,
            ),
          ),
        ),
        Text(
          '$goles',
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 17,
            color: Tema.texto,
          ),
        ),
      ],
    );
  }
}
