import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'route_paths.dart';
import 'package:fase5/presentation/features/home/pages/home_page.dart';
import 'package:fase5/presentation/features/search/pages/search_page.dart';
import 'package:fase5/presentation/features/support/pages/support_page.dart';
import 'package:fase5/presentation/features/cart/pages/cart_page.dart';
import 'package:fase5/presentation/features/products/pages/products_list_page.dart';
import 'package:fase5/presentation/features/products/pages/product_detail_page.dart';

import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../presentation/bloc/auth/auth_bloc.dart';
import '../../presentation/bloc/auth/auth_state.dart';
import '../../presentation/bloc/auth/auth_event.dart';
import '../../presentation/features/auth/widgets/register_dialog.dart';

/// GoRouter central configurado para la maqueta.
GoRouter createRouter({Listenable? refreshListenable}) => GoRouter(
  initialLocation: RoutePaths.login,
  refreshListenable: refreshListenable,
  redirect: (context, state) {
    final authState = context.read<AuthBloc>().state;
    final loggingIn = state.matchedLocation == RoutePaths.login;
    if (authState is AuthAuthenticated && loggingIn) return RoutePaths.home;
    if (authState is AuthUnauthenticated && !loggingIn) return RoutePaths.login;
    return null;
  },
  routes: [
    GoRoute(
      path: RoutePaths.login,
      builder: (context, st) => BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthUnauthenticated && state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error de login: ${state.error}')),
            );
          }
        },
        child: LoginPage(
          title: 'Iniciar Sesión',
          subtitle: 'Bienvenido de vuelta',
          logoWidget: const FlutterLogo(size: 72),
          onLogin: (email, password, rememberMe) {
            final username = email.trim();
            context.read<AuthBloc>().add(
              AuthLoginRequested(
                username: username,
                password: password,
                rememberMe: rememberMe,
              ),
            );
          },
          onForgotPassword: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Funcionalidad recuperar contraseña (pendiente)'),
              ),
            );
          },
          onSignUp: () async {
            final user = await RegisterDialog.show(context);
            if (user != null && context.mounted) {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Registro exitoso'),
                  content: Text(
                    'El usuario ${user.username} fue creado correctamente.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            }
          },
        ),
      ),
    ),
    GoRoute(path: RoutePaths.home, builder: (context, st) => const HomePage()),
    GoRoute(path: RoutePaths.search, builder: (context, st) => const SearchPage()),
    GoRoute(
      path: RoutePaths.support,
      builder: (context, st) => const SupportPage(),
    ),
    GoRoute(
      path: RoutePaths.cartSingle,
      builder: (context, st) => const CartPage(),
    ),
    GoRoute(
      path: RoutePaths.products,
      builder: (context, st) => const ProductsListPage(),
      routes: [
        GoRoute(
          path: ':id',
          builder: (context, st) =>
              ProductDetailPage(id: int.parse(st.pathParameters['id']!)),
        ),
      ],
    ),
  ],
);
