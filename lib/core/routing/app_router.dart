import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'route_paths.dart';
import 'package:fase5/presentation/features/home/pages/home_page.dart';
import 'package:fase5/presentation/features/search/pages/search_page.dart';
import 'package:fase5/presentation/features/support/pages/support_page.dart';
import 'package:fase5/presentation/features/cart/pages/cart_page.dart';
import 'package:fase5/presentation/features/products/pages/products_list_page.dart';
import 'package:fase5/presentation/features/products/pages/product_detail_page.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../presentation/bloc/auth/auth_bloc.dart';
import '../../presentation/bloc/auth/auth_state.dart';
import '../../presentation/features/auth/pages/login_page.dart';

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
      builder: (context, st) => const AuthLoginPage(),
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
