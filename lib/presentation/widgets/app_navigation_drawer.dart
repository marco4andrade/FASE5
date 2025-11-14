import 'package:flutter/material.dart';
import 'package:fase5/core/routing/route_paths.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fase5/presentation/bloc/cart/cart_bloc.dart';
import 'package:fase5/presentation/bloc/cart/cart_state.dart';
import 'package:fase5/presentation/bloc/auth/auth_bloc.dart';
import 'package:fase5/presentation/bloc/auth/auth_event.dart';
import 'app_navigation_tile.dart';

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
            const AppNavigationTile(
              icon: Icons.home,
              label: 'Inicio',
              route: RoutePaths.home,
            ),
            const AppNavigationTile(
              icon: Icons.grid_view,
              label: 'Catálogo',
              route: RoutePaths.products,
            ),
            BlocBuilder<CartBloc, CartState>(
              builder: (context, cartState) {
                final count = cartState is CartLoaded ? cartState.totalItems : 0;
                return AppNavigationTile(
                  icon: Icons.shopping_cart,
                  label: 'Carrito',
                  route: RoutePaths.cartSingle,
                  badgeCount: count > 0 ? count : null,
                );
              },
            ),
            const AppNavigationTile(
              icon: Icons.support_agent,
              label: 'Soporte',
              route: RoutePaths.support,
            ),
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

}
