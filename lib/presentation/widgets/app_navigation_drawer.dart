import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:fase5/core/routing/route_paths.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fase5/presentation/bloc/cart/cart_bloc.dart';
import 'package:fase5/presentation/bloc/cart/cart_state.dart';
import 'package:fase5/presentation/bloc/auth/auth_bloc.dart';
import 'package:fase5/presentation/bloc/auth/auth_event.dart';

/// Drawer de navegación principal para acceder a todas las páginas de la maqueta.
class AppNavigationDrawer extends StatelessWidget {
  const AppNavigationDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(0),
          children: [
            const DrawerHeader(
              child: Center(
                child: Pragma4Text(
                  'Mi Tienda',
                  variant: Pragma4TextType.headlineMedium,
                ),
              ),
            ),
            _item(context, Icons.home, 'Inicio', RoutePaths.home),
            _item(context, Icons.grid_view, 'Catálogo', RoutePaths.products),
            BlocBuilder<CartBloc, CartState>(
              builder: (context, cartState) {
                final count = cartState is CartLoaded ? cartState.totalItems : 0;
                return _itemWithBadge(
                  context,
                  Icons.shopping_cart,
                  'Carrito',
                  RoutePaths.cartSingle,
                  count > 0 ? count : null,
                );
              },
            ),
            _item(context, Icons.support_agent, 'Soporte', RoutePaths.support),
            const Pragma4Divider(),
            ListTile(
              leading: const Pragma4Icon(Icons.logout),
              title: const Pragma4Text('Cerrar Sesión'),
              onTap: () {
                // Cierra el drawer antes de navegar
                Navigator.of(context).pop();
                // Solicita logout al AuthBloc y deja que el router reaccione.
                context.read<AuthBloc>().add(const AuthLogoutRequested());
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sesión cerrada')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(BuildContext context, IconData icon, String label, String route) {
    return ListTile(
      leading: Pragma4Icon(icon),
      title: Pragma4Text(label),
      onTap: () {
        // Cierra el drawer antes de navegar
        Navigator.of(context).pop();
        // Navega después de cerrar el drawer en el próximo frame para evitar usar
        // BuildContext tras un gap async
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (Navigator.of(context).mounted) {
            context.go(route);
          }
        });
      },
    );
  }

  Widget _itemWithBadge(BuildContext context, IconData icon, String label, String route, int? badgeCount) {
    return ListTile(
      leading: Pragma4Icon(icon),
      title: Pragma4Text(label),
      trailing: badgeCount != null && badgeCount > 0 ? Pragma4Badge(
        text: '$badgeCount',
        variant: Pragma4ComponentVariant.primary,
      ) : null,
      onTap: () {
        Navigator.of(context).pop();
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (Navigator.of(context).mounted) {
            context.go(route);
          }
        });
      },
    );
  }
}
