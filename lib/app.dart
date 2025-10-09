import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'core/routing/app_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'presentation/bloc/auth/auth_bloc.dart';
import 'presentation/bloc/auth/auth_event.dart';
import 'core/routing/router_refresh.dart';
import 'core/theme/design_system_wrapper.dart';

class Fase5App extends StatefulWidget {
  const Fase5App({super.key});

  @override
  State<Fase5App> createState() => _Fase5AppState();
}

class _Fase5AppState extends State<Fase5App> {
  late GoRouter _router;
  RouterRefreshStream? _routerRefresh;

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
    // Crear router con refreshListenable ligado a AuthBloc
  final authBloc = context.read<AuthBloc>();
  _routerRefresh = RouterRefreshStream(authBloc.stream);
  _router = createRouter(refreshListenable: _routerRefresh);
    // Disparar la verificación de sesión una vez que el árbol de providers exista.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<AuthBloc>().add(const AuthAppStarted());
    });
  }

  @override
  void dispose() {
    _routerRefresh?.dispose();
    super.dispose();
  }
}
