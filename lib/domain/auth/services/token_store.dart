import 'package:dartz/dartz.dart';
import '../../../core/errors/domain_failures.dart';

abstract class TokenStore {
  Future<Either<DomainFailure, void>> saveToken(String token);
  Future<Either<DomainFailure, String?>> readToken();
  Future<Either<DomainFailure, void>> clear();
}
