import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart' as fs;
import '../../../domain/auth/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';
import '../../../core/errors/domain_failures.dart';

class AuthRepositoryImpl implements AuthRepository {
  final fs.UserRepositoryImpl userRepo;
  AuthRepositoryImpl({required this.userRepo});

  @override
  Future<Either<DomainFailure, String>> login(String username, String password) async {
    try {
      final token = await userRepo.login(username, password);
      return Right(token);
    } catch (e) {
      return Left(_mapAuthException(e));
    }
  }

  /// Mapea excepciones de autenticación a errores tipados del dominio
  DomainFailure _mapAuthException(Object e) {
    final errorMessage = e.toString().toLowerCase();
    
    if (errorMessage.contains('credential') || 
        errorMessage.contains('unauthorized') ||
        errorMessage.contains('invalid')) {
      return const InvalidCredentialsFailure();
    }
    
    if (errorMessage.contains('network') || 
        errorMessage.contains('connection')) {
      return const NetworkFailure();
    }
    
    if (errorMessage.contains('timeout')) {
      return const TimeoutFailure();
    }
    
    if (errorMessage.contains('server') || 
        errorMessage.contains('500')) {
      return const ServerFailure();
    }
    
    return UnknownFailure(
      message: 'Error de autenticación: ${e.toString()}',
      originalError: e,
    );
  }
}
