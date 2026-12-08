// lib/features/equipos/screens/pantalla_equipos.dart
import 'package:flutter/material.dart';

import '../data/equipos_local.dart';
import '../models/equipo.dart';

class PantallaEquipos extends StatefulWidget {
  const PantallaEquipos({super.key});

  @override
  State<PantallaEquipos> createState() => _PantallaEquiposState();
}

class _PantallaEquiposState extends State<PantallaEquipos> {
  // El Future se crea UNA vez y se guarda
  late final Future<List<Equipo>> _futuro = cargarEquipos();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Equipos')),
      body: FutureBuilder<List<Equipo>>(
        future: _futuro,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final equipos = snapshot.data!;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '${equipos.length} equipos',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView.separated(
                  itemCount: equipos.length,
                  separatorBuilder: (context, i) => const Divider(height: 1),
                  itemBuilder: (context, i) {
                    final e = equipos[i];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Color(e.color),
                        child: Text(
                          e.iniciales,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      title: Text(e.nombre),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
