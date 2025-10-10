import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart' as fs;
import '../../../domain/auth/repositories/auth_repository.dart';
import '../../../core/exceptions/app_exceptions.dart';

class AuthRepositoryImpl implements AuthRepository {
  final fs.UserRepositoryImpl userRepo;
  AuthRepositoryImpl({required this.userRepo});

  @override
  Future<String> login(String username, String password) async {
    try {
      // El paquete v2.2.0 ahora devuelve Either<Failure, String>
      final either = await userRepo.login(username, password);
      
      return either.fold(
        (failure) => throw _mapExternalFailure(failure),
        (token) => token,
      );
    } catch (e) {
      if (e is AppException) rethrow;
      throw _mapException(e);
    }
  }

  /// Mapea failures del paquete externo a nuestras AppException
  AppException _mapExternalFailure(dynamic externalFailure) {
    final errorMessage = externalFailure.toString().toLowerCase();
    
    if (errorMessage.contains('credential') || 
        errorMessage.contains('unauthorized') ||
        errorMessage.contains('invalid') ||
        errorMessage.contains('authentication')) {
      return const InvalidCredentialsException();
    }
    
    if (errorMessage.contains('network') || 
        errorMessage.contains('connection')) {
      return const NetworkException();
    }
    
    if (errorMessage.contains('timeout')) {
      return const TimeoutException();
    }
    
    if (errorMessage.contains('server') || 
        errorMessage.contains('500')) {
      return const ServerException();
    }
    
    return UnknownException(
      message: 'Error de autenticación: ${externalFailure.toString()}',
      originalError: externalFailure,
    );
  }

  /// Mapea excepciones generales a AppException
  AppException _mapException(Object e) {
    if (e.toString().contains('timeout')) {
      return const TimeoutException();
    }
    if (e.toString().contains('network')) {
      return const NetworkException();
    }
    return UnknownException(
      message: 'Error inesperado en autenticación: ${e.toString()}',
      originalError: e,
    );
  }
}
