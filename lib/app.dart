import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'core/routing/app_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'presentation/bloc/auth/auth_bloc.dart';
import 'core/routing/router_refresh.dart';
import 'core/theme/design_system_wrapper.dart';
import 'core/routing/navigation_registry.dart';
import 'presentation/routing/go_router_navigation_service.dart';

class Fase5App extends StatefulWidget {
  const Fase5App({super.key});

  @override
  State<Fase5App> createState() => _Fase5AppState();
}

class _Fase5AppState extends State<Fase5App> {
  late final GoRouter _router;
  late final RouterRefreshStream _routerRefresh;
  bool _initialized = false;

  @override
  Widget build(BuildContext context) {
    return AppDesignSystem(
      child: MaterialApp.router(
        title: 'FASE5',
        routerConfig: _router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    // Crear router con refreshListenable ligado a AuthBloc
    final authBloc = context.read<AuthBloc>();
    _routerRefresh = RouterRefreshStream(authBloc.stream);
    _router = createRouter(refreshListenable: _routerRefresh);
    // Registrar NavigationService para consumo en dominio (logout → login)
    NavigationRegistry.set(GoRouterNavigationService(_router));
    _initialized = true;
  }

  @override
  void dispose() {
    _routerRefresh.dispose();
    super.dispose();
  }
}
