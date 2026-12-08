// lib/core/widgets/avatar_circular.dart
import 'package:flutter/material.dart';

class AvatarCircular extends StatelessWidget {
  const AvatarCircular({
    super.key,
    required this.texto,
    required this.color,
    this.radio = 16,
  });

  final String texto;
  final Color color;
  final double radio;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radio,
      backgroundColor: color,
      child: Text(
        texto,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: radio * 0.7,
        ),
      ),
    );
  }
}
