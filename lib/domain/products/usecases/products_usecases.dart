import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';

/// Use cases for product management operations using fakestore_fase3_mandrade package
/// 
/// Provides direct access to product operations without custom repository layer
class ProductUsecases {
  final ProductRepositoryImpl _repository;
  
  ProductUsecases({ProductRepositoryImpl? repository})
    : _repository = repository ?? ProductRepositoryImpl(
        dataSource: FakeStoreRemoteDataSource()
      );
  
  /// Retrieves all available products
  Future<List<ProductModel>> getProducts() async {
    final either = await _repository.getAllProducts();
    return either.fold(
      (failure) => throw Exception('Error al obtener productos: ${failure.toString()}'),
      (products) => products,
    );
  }
  
  /// Retrieves detailed information for a specific product
  Future<ProductModel> getProductDetail(int id) async {
    final either = await _repository.getProductById(id);
    return either.fold(
      (failure) => throw Exception('Error al obtener producto $id: ${failure.toString()}'),
      (product) => product,
    );
  }
  
  /// Retrieves all available product categories
  /// Note: Implementation depends on available methods in the package
  Future<List<String>> getCategories() async {
    // TODO: Verificar el método correcto en el paquete fakestore_fase3_mandrade
    // por ahora retornamos una lista vacía hasta confirmar la API
    return <String>[];
  }
}