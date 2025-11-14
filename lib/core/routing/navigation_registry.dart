import 'navigation_service.dart';

/// Registro simple para exponer un NavigationService globalmente.
///
/// Se inicializa desde la capa de presentación (p. ej. en app.dart)
/// y puede ser consumido desde casos de uso sin acoplarse a UI.
class NavigationRegistry {
  static NavigationService? _service;

  static void set(NavigationService service) {
    _service = service;
  }

  static NavigationService get instance => _service ?? _NoopNavigationService();
}

class _NoopNavigationService implements NavigationService {
  @override
  void goToLogin() {
    // No-op por defecto para evitar NPE si aún no está inicializado.
  }
}
