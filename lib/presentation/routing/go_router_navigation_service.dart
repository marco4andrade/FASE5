import 'package:go_router/go_router.dart';
import 'package:fase5/core/routing/route_paths.dart';
import 'package:fase5/core/routing/navigation_service.dart';

/// Implementación de NavigationService usando GoRouter.
class GoRouterNavigationService implements NavigationService {
  final GoRouter _router;
  GoRouterNavigationService(this._router);

  @override
  void goToLogin() {
    _router.go(RoutePaths.login);
  }
}
