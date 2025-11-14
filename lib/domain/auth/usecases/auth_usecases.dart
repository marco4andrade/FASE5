import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart' as fs;
import '../../../core/exceptions/app_exceptions.dart';
import '../../../core/routing/navigation_registry.dart';

/// Casos de uso para autenticación
/// Encapsula toda la lógica de negocio de autenticación usando el paquete fakestore directamente
class AuthUsecases {
  final fs.UserRepositoryImpl _userRepository;

  AuthUsecases() : _userRepository = fs.UserRepositoryImpl();

  /// Inicia sesión del usuario
  /// Usa el paquete fakestore para autenticación sin guardar token persistentemente
  Future<String> login({
    required String username,
    required String password,
    bool rememberMe = false,
  }) async {
    try {
      // Usar directamente el repository del paquete fakestore con parámetros posicionales
      final either = await _userRepository.login(username, password);
      
      return either.fold(
        (failure) => throw UnauthorizedException(message: 'Error de autenticación: ${failure.toString()}'),
        (token) => token,
      );
    } catch (e) {
      if (e is UnauthorizedException) rethrow;
      throw UnauthorizedException(message: 'Error inesperado durante el login: $e');
    }
  }

  /// Cierra sesión del usuario
  /// Solo retorna true sin manejar token ya que no se guarda persistentemente
  Future<void> logout() async {
    // Nota de arquitectura:
    // - El dominio NO debe acoplarse a UI (GoRouter/Navigator). Para permitir
    //   solicitar navegación al login desde aquí, se usa una abstracción
    //   NavigationService (inyectada vía un registro) definida en core/.
    // - Esto mantiene Clean Architecture: el dominio desconoce detalles de UI
    //   pero puede expresar la intención de navegación.

    // Si en el futuro se persiste un token, aquí debería limpiarse.

    // Solicitar navegación al login mediante el servicio registrado por la UI.
    NavigationRegistry.instance.goToLogin();
  }

  /// Verifica si hay un token válido
  /// Como no guardamos token persistentemente, siempre retorna null
  /// La aplicación siempre requerirá login al iniciar
  Future<String?> getToken() async {
    // Sin almacenamiento persistente, siempre retorna null
    // La aplicación requerirá login en cada inicio
    return null;
  }

  /// Verifica si el usuario está autenticado
  /// Como no hay token persistente, siempre retorna false
  bool isAuthenticated() {
    // Sin token persistente, siempre retorna false
    return false;
  }

  /// Obtiene información del usuario actual usando el token
  /// Nota: Requiere que se pase el token como parámetro ya que no se almacena
  Future<fs.UserModel?> getCurrentUser(String token) async {
    try {
      // Si el paquete fakestore tiene método para obtener usuario actual
      // Se implementaría aquí usando el token
      // Por ahora retorna null ya que el token no se persiste
      return null;
    } catch (e) {
      throw UnauthorizedException(message: 'Error obteniendo información del usuario: $e');
    }
  }
}
