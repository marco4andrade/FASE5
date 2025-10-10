import '../../../domain/products/entities/product_entity.dart';
import '../../../domain/products/repositories/product_repository.dart';
import '../../../core/exceptions/app_exceptions.dart';
import '../datasources/product_local_mock_source.dart';
import '../mappers/product_mapper.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductLocalDataSource local;
  const ProductRepositoryImpl({required this.local});

  @override
  Future<ProductEntity> getProduct(int id) async {
    try {
      final model = await local.getProduct(id);
      if (model == null) {
        throw ProductNotFoundException(productId: id.toString());
      }
      final entity = ProductMapper.fromModel(model);
      return entity;
    } catch (e) {
      if (e is AppException) rethrow;
      throw _mapException(e);
    }
  }

  @override
  Future<List<ProductEntity>> getProducts() async {
    try {
      final models = await local.getProducts();
      final entities = models.map(ProductMapper.fromModel).toList();
      return entities;
    } catch (e) {
      if (e is AppException) rethrow;
      throw _mapException(e);
    }
  }

  @override
  Future<List<String>> getCategories() async {
    try {
      final categories = await local.getCategories();
      return categories;
    } catch (e) {
      if (e is AppException) rethrow;
      throw CategoriesLoadException(
        message: 'Error al cargar categorías: ${e.toString()}',
      );
    }
  }

  /// Mapea excepciones a errores tipados del dominio
  AppException _mapException(Object e) {
    // Aquí podríamos mapear diferentes tipos de excepciones
    // a diferentes tipos de AppException
    if (e.toString().contains('timeout')) {
      return const TimeoutException();
    }
    if (e.toString().contains('network')) {
      return const NetworkException();
    }
    return UnknownException(
      message: 'Error inesperado: ${e.toString()}',
      originalError: e,
    );
  }
}
