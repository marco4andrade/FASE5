import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/auth/services/token_store.dart';
import '../../core/exceptions/app_exceptions.dart';

class AuthTokenStorage implements TokenStore {
  static const _key = 'auth_token';

  @override
  Future<void> saveToken(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, token);
    } catch (e) {
      throw StorageException(
        message: 'Error al guardar token: ${e.toString()}',
      );
    }
  }

  @override
  Future<String?> readToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_key);
    } catch (e) {
      throw StorageException(
        message: 'Error al leer token: ${e.toString()}',
      );
    }
  }

  @override
  Future<void> clear() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_key);
    } catch (e) {
      throw StorageException(
        message: 'Error al limpiar token: ${e.toString()}',
      );
    }
  }
}
