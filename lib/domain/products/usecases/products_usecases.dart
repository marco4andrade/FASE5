import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

/// Use cases for product management operations
/// 
/// Groups related product operations that share the same repository
/// and have simple, direct implementations.
class GetProducts {
  final ProductRepository repository;
  const GetProducts(this.repository);
  
  /// Retrieves all available products
  Future<List<ProductEntity>> call() => repository.getProducts();
}

class GetProductDetail {
  final ProductRepository repository;
  const GetProductDetail(this.repository);
  
  /// Retrieves detailed information for a specific product
  Future<ProductEntity> call(int id) => repository.getProduct(id);
}

class GetCategories {
  final ProductRepository repository;
  const GetCategories(this.repository);

  /// Retrieves all available product categories
  Future<List<String>> call() => repository.getCategories();
}