/// Abstracción para navegación desde capas no-UI.
///
/// Permite solicitar navegación sin acoplarse a GoRouter/Navigator en el
/// dominio. Debe ser implementado en la capa de presentación.
abstract class NavigationService {
  void goToLogin();
}
