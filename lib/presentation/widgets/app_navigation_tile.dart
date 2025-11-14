import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:fase4_system_design/fase4_system_design.dart';

/// Tile reutilizable para navegación en el Drawer.
///
/// Evita funciones que devuelven Widgets y encapsula la lógica
/// de cierre del Drawer y navegación segura con GoRouter.
class AppNavigationTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String route;
  final int? badgeCount;

  const AppNavigationTile({
    super.key,
    required this.icon,
    required this.label,
    required this.route,
    this.badgeCount,
  });

  @override
  Widget build(BuildContext context) {
    // Capturamos el router antes de cerrar el Drawer para evitar usar
    // un BuildContext desactivado en el siguiente frame.
    final router = GoRouter.of(context);

    return ListTile(
      leading: Pragma4Icon(icon),
      title: Pragma4Text(label),
      trailing: (badgeCount != null && badgeCount! > 0)
          ? Pragma4Badge(
              text: '$badgeCount',
              variant: Pragma4ComponentVariant.primary,
            )
          : null,
      onTap: () {
        // Cierra el drawer antes de navegar
        Navigator.of(context).pop();
        // Navega en el siguiente frame usando la referencia segura del router
        WidgetsBinding.instance.addPostFrameCallback((_) {
          router.go(route);
        });
      },
    );
  }
}
