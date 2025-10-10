import '../repositories/auth_repository.dart';
import 'token_store.dart';
import '../../../core/exceptions/app_exceptions.dart';

/// Servicio de autenticación que usa abstracciones del dominio.
class AuthService {
  final AuthRepository userRepo;
  final TokenStore storage;
  String? _cachedToken;

  AuthService({required this.userRepo, required this.storage});

  Future<bool> get isLoggedIn async {
    try {
      final token = await getToken();
      return token != null;
    } catch (e) {
      return false;
    }
  }

  Future<String?> getToken() async {
    if (_cachedToken != null) return _cachedToken;
    
    final token = await storage.readToken();
    _cachedToken = token;
    return token;
  }

  Future<String> login({
    required String username, 
    required String password, 
    bool rememberMe = true
  }) async {
    try {
      final token = await userRepo.login(username, password);
      _cachedToken = token;
      
      if (rememberMe) {
        await storage.saveToken(token);
      } else {
        // Aseguramos que no quede token previo persistido si el usuario desmarca.
        await storage.clear();
      }
      
      return token;
    } catch (e) {
      if (e is AppException) rethrow;
      throw UnknownException(
        message: 'Error durante el login: ${e.toString()}',
        originalError: e,
      );
    }
  }

  Future<void> logout() async {
    _cachedToken = null;
    await storage.clear();
  }
}
