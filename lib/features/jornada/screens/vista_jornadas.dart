import 'package:flutter/material.dart';

import '../../../core/tema.dart';
import '../data/partidos_local.dart';
import '../models/partido.dart';
import '../widgets/tarjeta_partido.dart';

class VistaJornadas extends StatefulWidget {
  const VistaJornadas({super.key});

  @override
  State<VistaJornadas> createState() => _VistaJornadasState();
}

class _VistaJornadasState extends State<VistaJornadas> {
  static const int jornadaActual = 1;

  // El Future se crea UNA vez y se guarda
  late final Future<List<Partido>> _futuro = cargarPartidos();

  @override
  Widget build(BuildContext context) {
    // Sin color propio: el fondo (imagen + velo) lo pone ScaffoldPrincipal
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Jornada $jornadaActual',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Tu porra para esta jornada',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.event_outlined, color: Colors.white, size: 16),
                      SizedBox(width: 8),
                      Text(
                        'Se cierra el: Sáb 12 oct · 16:00',
                        style: TextStyle(color: Colors.white, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Tema.fondoPagina,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: FutureBuilder<List<Partido>>(
                future: _futuro,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  // Solo los partidos de esta jornada
                  final partidos = <Partido>[];
                  for (final p in snapshot.data!) {
                    if (p.jornada == jornadaActual) {
                      partidos.add(p);
                    }
                  }

                  return Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.only(top: 16, bottom: 8),
                          itemCount: partidos.length,
                          itemBuilder: (context, i) {
                            final primero = i == 0;
                            final ultimo = i == partidos.length - 1;

                            return Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(primero ? 18 : 0),
                                  bottom: Radius.circular(ultimo ? 18 : 0),
                                ),
                              ),
                              child: Column(
                                children: [
                                  TarjetaPartido(partido: partidos[i]),
                                  if (!ultimo)
                                    const Divider(
                                      height: 1,
                                      indent: 14,
                                      endIndent: 14,
                                      color: Tema.borde,
                                    ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                        child: FilledButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Pronósticos guardados'),
                              ),
                            );
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.black,
                            minimumSize: const Size.fromHeight(52),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            'Guardar pronósticos',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}