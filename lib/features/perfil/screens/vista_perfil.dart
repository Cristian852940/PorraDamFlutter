// lib/features/perfil/screens/vista_perfil.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/tema.dart';
import '../../../core/widgets/avatar_circular.dart';
import '../../bienvenida/providers/alias_provider.dart';
import '../../clasificacion/providers/puntos_provider.dart';

class VistaPerfil extends ConsumerWidget {
  const VistaPerfil({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alias = ref.watch(aliasProvider);
    final puntos = ref.watch(puntosTotalesProvider);

    String inicial = '?';
    if (alias.isNotEmpty) {
      inicial = alias.substring(0, 1).toUpperCase();
    }

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const SizedBox(height: 16),
        Center(
          child: AvatarCircular(texto: inicial, color: Tema.verde, radio: 44),
        ),
        const SizedBox(height: 14),
        Text(
          alias,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: Tema.texto,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '$puntos puntos',
          textAlign: TextAlign.center,
          style: const TextStyle(color: Tema.gris, fontSize: 14),
        ),
        const SizedBox(height: 32),
        FilledButton.tonalIcon(
          onPressed: () => context.push('/equipos'),
          icon: const Icon(Icons.shield_outlined),
          label: const Text('Ver equipos'),
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(50),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () {
            ref.read(aliasProvider.notifier).cambiar('');
            context.go('/bienvenida');
          },
          icon: const Icon(Icons.logout),
          label: const Text('Cerrar sesión'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(50),
          ),
        ),
      ],
    );
  }
}
