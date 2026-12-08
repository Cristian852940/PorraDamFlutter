// lib/app/router.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/bienvenida/providers/alias_provider.dart';
import '../features/bienvenida/screens/pantalla_bienvenida.dart';
import '../features/clasificacion/screens/vista_clasificacion.dart';
import '../features/equipos/screens/pantalla_equipos.dart';
import '../features/jornada/screens/vista_jornadas.dart';
import '../features/perfil/screens/vista_perfil.dart';
import '../features/resultados/screens/vista_resultados.dart';
import 'scaffold_principal.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/jornadas',
    redirect: (context, state) {
      final alias = ref.read(aliasProvider);
      final enBienvenida = state.matchedLocation == '/bienvenida';

      if (alias.isEmpty && !enBienvenida) {
        return '/bienvenida'; // sin alias
      }
      return null; // seguir
    },
    routes: [
      // Fuera del shell: pantalla completa
      GoRoute(
        path: '/bienvenida',
        builder: (context, state) => const PantallaBienvenida(),
      ),
      // Un único Scaffold con barra inferior para las cuatro pestañas
      ShellRoute(
        builder: (context, state, child) => ScaffoldPrincipal(child: child),
        routes: [
          GoRoute(
            path: '/jornadas',
            builder: (context, state) => const VistaJornadas(),
          ),
          GoRoute(
            path: '/resultados',
            builder: (context, state) => const VistaResultados(),
          ),
          GoRoute(
            path: '/clasificacion',
            builder: (context, state) => const VistaClasificacion(),
          ),
          GoRoute(
            path: '/perfil',
            builder: (context, state) => const VistaPerfil(),
          ),
        ],
      ),
      // Opcional (nota extra): equipos, pantalla completa con su Scaffold
      GoRoute(
        path: '/equipos',
        builder: (context, state) => const PantallaEquipos(),
      ),
    ],
  );
});
