// lib/app/scaffold_principal.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/tema.dart';
import '../features/clasificacion/providers/puntos_provider.dart';

// Misma imagen que la pantalla de bienvenida
const String _rutaFondo = 'assets/images/fondo_bienvenida.webp';

class ScaffoldPrincipal extends ConsumerWidget {
  const ScaffoldPrincipal({super.key, required this.child});

  final Widget child; // la pestaña activa

  static const List<String> _rutas = [
    '/jornadas',
    '/resultados',
    '/clasificacion',
    '/perfil',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final puntos = ref.watch(puntosTotalesProvider);
    final ruta = GoRouterState.of(context).uri.path;
    final indice = _rutas.indexWhere(ruta.startsWith);
    final esJornada = ruta.startsWith('/jornadas');

    return Stack(
      children: [
        // Capa 1: la imagen de fondo (detrás de la barra superior)
        Positioned.fill(
          child: Image.asset(
            _rutaFondo,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stack) {
              return Container(color: Tema.fondoOscuro);
            },
          ),
        ),
        // Capa 2: velo oscuro para que se lea el texto blanco
        Positioned.fill(
          child: ColoredBox(
            color: Tema.fondoOscuro.withValues(alpha: 0.80),
          ),
        ),
        // Capa 3: el ÚNICO Scaffold de las pestañas, transparente
        Positioned.fill(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              scrolledUnderElevation: 0,
              elevation: 0,
              foregroundColor: Colors.white,
              centerTitle: true,
              leading: const Icon(Icons.menu),
              title: const Text(
                'Porra DAM',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              actions: [
                Container(
                  margin: const EdgeInsets.only(right: 14),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Tema.verdeClaro,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '$puntos pts',
                    style: const TextStyle(
                      color: Tema.verde,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
            // Jornada deja ver la imagen en su cabecera; el resto de
            // pestañas llevan fondo claro debajo de la barra superior
            body: esJornada
                ? child
                : ColoredBox(color: Tema.fondoPagina, child: child),
            bottomNavigationBar: NavigationBar(
              selectedIndex: indice < 0 ? 0 : indice,
              onDestinationSelected: (i) => context.go(_rutas[i]),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.sports_soccer),
                  label: 'Jornada',
                ),
                NavigationDestination(
                  icon: Icon(Icons.fact_check),
                  label: 'Resultados',
                ),
                NavigationDestination(
                  icon: Icon(Icons.leaderboard),
                  label: 'Clasificación',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person),
                  label: 'Perfil',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}