import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/auth/services/token_store.dart';
import 'package:dartz/dartz.dart';
import '../../core/errors/domain_failures.dart';

class AuthTokenStorage implements TokenStore {
  static const _key = 'auth_token';

  @override
  Future<Either<DomainFailure, void>> saveToken(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, token);
      return Right(null);
    } catch (e) {
      return Left(StorageFailure(
        message: 'Error al guardar token: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<DomainFailure, String?>> readToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(_key);
      return Right(token);
    } catch (e) {
      return Left(StorageFailure(
        message: 'Error al leer token: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<DomainFailure, void>> clear() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_key);
      return Right(null);
    } catch (e) {
      return Left(StorageFailure(
        message: 'Error al limpiar token: ${e.toString()}',
      ));
    }
  }
}
