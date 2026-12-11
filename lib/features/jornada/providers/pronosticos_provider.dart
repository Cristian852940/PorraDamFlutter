import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/pronostico.dart';

class PronosticosNotifier extends Notifier<Map<int, Pronostico>> {
  @override
  Map<int, Pronostico> build() => {}; // estado inicial: vacío

  void guardar(Pronostico p) {
    final nuevo = Map<int, Pronostico>.from(state);
    nuevo[p.partidoId] = p;
    state = nuevo;
  }

  void borrar(int partidoId) {
    final nuevo = Map<int, Pronostico>.from(state);
    nuevo.remove(partidoId);
    state = nuevo;
  }
}

final pronosticosProvider =
    NotifierProvider<PronosticosNotifier, Map<int, Pronostico>>(
  PronosticosNotifier.new,
);
