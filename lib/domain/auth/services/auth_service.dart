import '../repositories/auth_repository.dart';
import 'token_store.dart';
import 'package:dartz/dartz.dart';
import '../../../core/errors/domain_failures.dart';

/// Servicio de autenticación que usa abstracciones del dominio.
class AuthService {
  final AuthRepository userRepo;
  final TokenStore storage;
  String? _cachedToken;

  AuthService({required this.userRepo, required this.storage});

  Future<Either<DomainFailure, bool>> get isLoggedIn async {
    final tokenResult = await getToken();
    return tokenResult.map((token) => token != null);
  }

  Future<Either<DomainFailure, String?>> getToken() async {
    if (_cachedToken != null) return Right(_cachedToken);
    
    final result = await storage.readToken();
    return result.map((token) {
      _cachedToken = token;
      return token;
    });
  }

  Future<Either<DomainFailure, String>> login({
    required String username, 
    required String password, 
    bool rememberMe = true
  }) async {
    final loginResult = await userRepo.login(username, password);
    
    return await loginResult.fold(
      (failure) async => Left(failure),
      (token) async {
        _cachedToken = token;
        
        if (rememberMe) {
          final saveResult = await storage.saveToken(token);
          return saveResult.map((_) => token);
        } else {
          // Aseguramos que no quede token previo persistido si el usuario desmarca.
          final clearResult = await storage.clear();
          return clearResult.map((_) => token);
        }
      },
    );
  }

  Future<Either<DomainFailure, void>> logout() async {
    _cachedToken = null;
    return storage.clear();
  }
}
