// lib/features/bienvenida/screens/pantalla_bienvenida.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/tema.dart';
import '../providers/alias_provider.dart';

// Imagen de fondo: coloca tu archivo en assets/images/ con este nombre
// (o cambia la ruta aquí si tu imagen se llama de otra forma).
const String rutaFondo = 'assets/images/fondo_bienvenida.webp';

class PantallaBienvenida extends ConsumerStatefulWidget {
  const PantallaBienvenida({super.key});

  @override
  ConsumerState<PantallaBienvenida> createState() => _PantallaBienvenidaState();
}

class _PantallaBienvenidaState extends ConsumerState<PantallaBienvenida> {
  final _formKey = GlobalKey<FormState>();
  final _aliasCtrl = TextEditingController();
  final _grupoCtrl = TextEditingController();

  @override
  void dispose() {
    _aliasCtrl.dispose();
    _grupoCtrl.dispose();
    super.dispose();
  }

  String? _validarAlias(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Escribe un alias';
    }
    if (valor.trim().length < 3) {
      return 'Mínimo 3 caracteres';
    }
    return null;
  }

  void _entrar() {
    if (_formKey.currentState!.validate()) {
      ref.read(aliasProvider.notifier).cambiar(_aliasCtrl.text);
      context.go('/jornadas');
    }
  }

  InputDecoration _decoracion(String pista, IconData icono) {
    return InputDecoration(
      hintText: pista,
      hintStyle: const TextStyle(color: Tema.gris, fontSize: 14),
      prefixIcon: Icon(icono, color: Tema.gris),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Tema.borde),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Tema.verde, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 1.5),
      ),
    );
  }

  Widget _etiqueta(String texto) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        texto,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.8,
          color: Tema.gris,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Imagen de fondo (si falta el archivo, se ve un color liso)
          Positioned.fill(
            child: Image.asset(
            rutaFondo,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) {
                return Container(color: Tema.fondoOscuro);
              },
            ),
          ),
          // Degradado oscuro para que se lea el texto
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.15),
                    Colors.black.withValues(alpha: 0.80),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 48,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: 'Porra ',
                                style: TextStyle(color: Colors.white),
                              ),
                              TextSpan(
                                text: 'DAM',
                                style: TextStyle(color: Tema.turquesa),
                              ),
                            ],
                          ),
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Pronostica los partidos de cada jornada y compite '
                          'con tu clase. ¿Quién acertará más?',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _etiqueta('TU ALIAS'),
                                TextFormField(
                                  controller: _aliasCtrl,
                                  validator: _validarAlias,
                                  textInputAction: TextInputAction.next,
                                  decoration: _decoracion(
                                    'Escribe tu nombre o alias',
                                    Icons.person_outline,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                _etiqueta('CÓDIGO DEL GRUPO'),
                                TextFormField(
                                  controller: _grupoCtrl,
                                  textInputAction: TextInputAction.done,
                                  onFieldSubmitted: (_) => _entrar(),
                                  decoration: _decoracion(
                                    'p. ej. 1A - DAM - 2026',
                                    Icons.groups_outlined,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                FilledButton(
                                  onPressed: _entrar,
                                  style: FilledButton.styleFrom(
                                    backgroundColor: Colors.black,
                                    minimumSize: const Size.fromHeight(54),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Entrar a la porra',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Icon(Icons.arrow_forward, size: 20),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
