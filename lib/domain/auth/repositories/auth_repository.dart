import 'package:dartz/dartz.dart';
import '../../../core/errors/domain_failures.dart';

abstract class AuthRepository {
  Future<Either<DomainFailure, String>> login(String username, String password);
}
