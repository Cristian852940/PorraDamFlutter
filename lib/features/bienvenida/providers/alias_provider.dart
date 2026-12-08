// lib/features/bienvenida/providers/alias_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AliasNotifier extends Notifier<String> {
  @override
  String build() => ''; // sin alias al arrancar

  void cambiar(String alias) {
    state = alias.trim();
  }
}

final aliasProvider = NotifierProvider<AliasNotifier, String>(
  AliasNotifier.new,
);
