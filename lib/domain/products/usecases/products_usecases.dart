import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';
import 'package:dartz/dartz.dart';
import '../../../core/errors/domain_failures.dart';

/// Use cases for product management operations
/// 
/// Groups related product operations that share the same repository
/// and have simple, direct implementations.
class GetProducts {
  final ProductRepository repository;
  const GetProducts(this.repository);
  
  /// Retrieves all available products
  Future<Either<DomainFailure, List<ProductEntity>>> call() => repository.getProducts();
}

class GetProductDetail {
  final ProductRepository repository;
  const GetProductDetail(this.repository);
  
  /// Retrieves detailed information for a specific product
  Future<Either<DomainFailure, ProductEntity>> call(int id) => repository.getProduct(id);
}

class GetCategories {
  final ProductRepository repository;
  const GetCategories(this.repository);

  /// Retrieves all available product categories
  Future<Either<DomainFailure, List<String>>> call() => repository.getCategories();
}