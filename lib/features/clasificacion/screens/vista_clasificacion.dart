// lib/features/clasificacion/screens/vista_clasificacion.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/tema.dart';
import '../../../core/utilidades.dart';
import '../../../core/widgets/avatar_circular.dart';
import '../../../core/widgets/selector_pildora.dart';
import '../../bienvenida/providers/alias_provider.dart';
import '../providers/puntos_provider.dart';

class _Participante {
  const _Participante(this.nombre, this.puntos, {this.esYo = false});

  final String nombre;
  final int puntos;
  final bool esYo;
}

// Resto de la clase (datos fijos, es una pantalla estática)
const List<_Participante> _otros = [
  _Participante('LUCÍA R.', 45),
  _Participante('PabloDev', 41),
  _Participante('Nerea_K', 40),
  _Participante('Hugo M.', 35),
  _Participante('Aitana', 33),
  _Participante('xavier.dev', 30),
  _Participante('Irene G.', 27),
  _Participante('Sara P.', 25),
  _Participante('Dani_804', 19),
];

class VistaClasificacion extends ConsumerWidget {
  const VistaClasificacion({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final total = ref.watch(puntosTotalesProvider);
    final alias = ref.watch(aliasProvider);

    final lista = <_Participante>[];
    lista.addAll(_otros);
    lista.add(_Participante('Tú · $alias', total, esYo: true));
    lista.sort((a, b) => b.puntos.compareTo(a.puntos));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'Clasificación',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: Tema.texto,
                  ),
                ),
              ),
              const SelectorPildora(texto: 'General'),
            ],
          ),
        ),
        Expanded(
          child: Container(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(14, 12, 14, 8),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 30,
                        child: Text('#', style: _estiloCabecera),
                      ),
                      Expanded(
                        child: Text('Participante', style: _estiloCabecera),
                      ),
                      Text('Puntos', style: _estiloCabecera),
                    ],
                  ),
                ),
                const Divider(height: 1, color: Tema.borde),
                Expanded(
                  child: ListView.builder(
                    itemCount: lista.length,
                    itemBuilder: (context, i) {
                      return _FilaClasificacion(
                        posicion: i + 1,
                        participante: lista[i],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

const TextStyle _estiloCabecera = TextStyle(
  fontSize: 12,
  fontWeight: FontWeight.w600,
  color: Tema.gris,
);

class _FilaClasificacion extends StatelessWidget {
  const _FilaClasificacion({required this.posicion, required this.participante});

  final int posicion;
  final _Participante participante;

  Widget _insignia() {
    Color? fondo;
    if (posicion == 1) {
      fondo = const Color(0xFFE5A700); // oro
    } else if (posicion == 2) {
      fondo = const Color(0xFF9AA5AB); // plata
    } else if (posicion == 3) {
      fondo = const Color(0xFFCD7F32); // bronce
    }

    if (fondo == null) {
      return Text(
        '$posicion',
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          color: Tema.texto,
          fontSize: 14,
        ),
      );
    }

    return Container(
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: fondo, shape: BoxShape.circle),
      child: Text(
        '$posicion',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final nombre = participante.nombre;

    return Container(
      color: participante.esYo ? Tema.verdeClaro : null,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          SizedBox(width: 30, child: _insignia()),
          AvatarCircular(
            texto: nombre.substring(0, 1).toUpperCase(),
            color: participante.esYo ? Tema.verde : colorDe(nombre),
            radio: 15,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Row(
              children: [
                Flexible(
                  child: Text(
                    nombre,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight:
                          participante.esYo ? FontWeight.bold : FontWeight.w600,
                      color: Tema.texto,
                      fontSize: 14,
                    ),
                  ),
                ),
                if (posicion == 1)
                  const Padding(
                    padding: EdgeInsets.only(left: 6),
                    child: Icon(
                      Icons.emoji_events,
                      size: 16,
                      color: Color(0xFFE5A700),
                    ),
                  ),
              ],
            ),
          ),
          Text(
            '${participante.puntos}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: Tema.texto,
            ),
          ),
        ],
      ),
    );
  }
}
