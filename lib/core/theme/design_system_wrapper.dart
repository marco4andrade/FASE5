import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';

/// Envuelve el árbol con el design system del paquete fase4_system_design.
class AppDesignSystem extends StatelessWidget {
  final Widget child;
  const AppDesignSystem({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Pragma4DesignSystem(child: child);
  }
}
