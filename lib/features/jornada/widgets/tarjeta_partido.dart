// lib/features/jornada/widgets/tarjeta_partido.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/tema.dart';
import '../../../core/utilidades.dart';
import '../../../core/widgets/avatar_circular.dart';
import '../models/partido.dart';
import '../models/pronostico.dart';
import '../providers/pronosticos_provider.dart';

class TarjetaPartido extends ConsumerWidget {
  const TarjetaPartido({super.key, required this.partido});

  final Partido partido;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pronosticos = ref.watch(pronosticosProvider); // leer y escuchar

    int golesLocal = 0;
    int golesVisitante = 0;
    if (pronosticos.containsKey(partido.id)) {
      final p = pronosticos[partido.id]!;
      golesLocal = p.local;
      golesVisitante = p.visitante;
    }

    void guardar(int local, int visitante) {
      if (local < 0 || visitante < 0 || local > 20 || visitante > 20) {
        return;
      }
      ref.read(pronosticosProvider.notifier).guardar(
            Pronostico(
              partidoId: partido.id,
              local: local,
              visitante: visitante,
            ),
          );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                _FilaEquipo(nombre: partido.local),
                const SizedBox(height: 8),
                _FilaEquipo(nombre: partido.visitante),
              ],
            ),
          ),
          Column(
            children: [
              _Marcador(
                valor: golesLocal,
                alSubir: () => guardar(golesLocal + 1, golesVisitante),
                alBajar: () => guardar(golesLocal - 1, golesVisitante),
              ),
              const SizedBox(height: 8),
              _Marcador(
                valor: golesVisitante,
                alSubir: () => guardar(golesLocal, golesVisitante + 1),
                alBajar: () => guardar(golesLocal, golesVisitante - 1),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FilaEquipo extends StatelessWidget {
  const _FilaEquipo({required this.nombre});

  final String nombre;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Row(
        children: [
          AvatarCircular(
            texto: inicialesDe(nombre),
            color: colorDe(nombre),
            radio: 15,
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
        ],
      ),
    );
  }
}

class _Marcador extends StatelessWidget {
  const _Marcador({
    required this.valor,
    required this.alSubir,
    required this.alBajar,
  });

  final int valor;
  final VoidCallback alSubir;
  final VoidCallback alBajar;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: const EdgeInsets.only(left: 12, right: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Tema.borde),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 22,
            child: Text(
              '$valor',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
                color: Tema.texto,
              ),
            ),
          ),
          const SizedBox(width: 4),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: alSubir,
                child: const Icon(
                  Icons.keyboard_arrow_up,
                  size: 18,
                  color: Tema.gris,
                ),
              ),
              InkWell(
                onTap: alBajar,
                child: const Icon(
                  Icons.keyboard_arrow_down,
                  size: 18,
                  color: Tema.gris,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
