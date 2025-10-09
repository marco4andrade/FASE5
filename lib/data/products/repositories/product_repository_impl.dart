import '../../../domain/products/entities/product_entity.dart';
import '../../../domain/products/repositories/product_repository.dart';
import 'package:dartz/dartz.dart';
import '../../../core/errors/domain_failures.dart';
import '../datasources/product_local_mock_source.dart';
import '../mappers/product_mapper.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductLocalDataSource local;
  const ProductRepositoryImpl({required this.local});

  @override
  Future<Either<DomainFailure, ProductEntity>> getProduct(int id) async {
    try {
      final model = await local.getProduct(id);
      if (model == null) {
        return Left(ProductNotFoundFailure(productId: id.toString()));
      }
      final entity = ProductMapper.fromModel(model);
      return Right(entity);
    } catch (e) {
      return Left(_mapException(e));
    }
  }

  @override
  Future<Either<DomainFailure, List<ProductEntity>>> getProducts() async {
    try {
      final models = await local.getProducts();
      final entities = models.map(ProductMapper.fromModel).toList();
      return Right(entities);
    } catch (e) {
      return Left(_mapException(e));
    }
  }

  @override
  Future<Either<DomainFailure, List<String>>> getCategories() async {
    try {
      final categories = await local.getCategories();
      return Right(categories);
    } catch (e) {
      return Left(CategoriesLoadFailure(
        message: 'Error al cargar categorías: ${e.toString()}',
      ));
    }
  }

  /// Mapea excepciones a errores tipados del dominio
  DomainFailure _mapException(Object e) {
    // Aquí podríamos mapear diferentes tipos de excepciones
    // a diferentes tipos de DomainFailure
    if (e.toString().contains('timeout')) {
      return const TimeoutFailure();
    }
    if (e.toString().contains('network')) {
      return const NetworkFailure();
    }
    return UnknownFailure(
      message: 'Error inesperado: ${e.toString()}',
      originalError: e,
    );
  }
}
