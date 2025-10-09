import '../entities/product_entity.dart';
import 'package:dartz/dartz.dart';
import '../../../core/errors/domain_failures.dart';

abstract class ProductRepository {
  Future<Either<DomainFailure, List<ProductEntity>>> getProducts();
  Future<Either<DomainFailure, ProductEntity>> getProduct(int id);
  Future<Either<DomainFailure, List<String>>> getCategories();
}
