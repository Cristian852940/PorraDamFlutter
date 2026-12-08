// lib/core/widgets/selector_pildora.dart
import 'package:flutter/material.dart';

import '../tema.dart';

// Selector estático tipo "Jornada 1 ▾" (solo visual)
class SelectorPildora extends StatelessWidget {
  const SelectorPildora({super.key, required this.texto});

  final String texto;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Tema.borde),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            texto,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Tema.texto,
            ),
          ),
          const Icon(Icons.keyboard_arrow_down, size: 18, color: Tema.gris),
        ],
      ),
    );
  }
}
