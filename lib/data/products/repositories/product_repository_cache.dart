import '../../../domain/products/entities/product_entity.dart';
import '../../../domain/products/repositories/product_repository.dart';
import 'package:dartz/dartz.dart';
import '../../../core/errors/domain_failures.dart';

/// Decorador de cache en memoria simple para lista de productos.
class CachedProductRepository implements ProductRepository {
  final ProductRepository _inner;
  List<ProductEntity>? _cache;
  DateTime? _lastFetch;
  final Duration ttl;
  List<String>? _categoriesCache;
  DateTime? _categoriesLastFetch;

  CachedProductRepository(this._inner, {this.ttl = const Duration(minutes: 5)});

  bool get _fresh => _lastFetch != null && DateTime.now().difference(_lastFetch!) < ttl;

  @override
  Future<Either<DomainFailure, ProductEntity>> getProduct(int id) async {
    if (_cache != null) {
      try {
        final found = _cache!.firstWhere((p) => p.id == id);
        return Right(found);
      } catch (_) {
        // Product not in cache, continue to fetch from inner
      }
    }
    return _inner.getProduct(id);
  }

  @override
  Future<Either<DomainFailure, List<ProductEntity>>> getProducts() async {
    if (_cache != null && _fresh) return Right(_cache!);
    
    final result = await _inner.getProducts();
    return result.map((data) {
      _cache = data;
      _lastFetch = DateTime.now();
      return data;
    });
  }

  bool get _categoriesFresh => _categoriesLastFetch != null && DateTime.now().difference(_categoriesLastFetch!) < ttl;

  @override
  Future<Either<DomainFailure, List<String>>> getCategories() async {
    if (_categoriesCache != null && _categoriesFresh) {
      return Right(_categoriesCache!);
    }
    
    final result = await _inner.getCategories();
    return result.map((data) {
      _categoriesCache = data;
      _categoriesLastFetch = DateTime.now();
      return data;
    });
  }
}