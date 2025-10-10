import '../../../domain/products/entities/product_entity.dart';
import '../../../domain/products/repositories/product_repository.dart';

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
  Future<ProductEntity> getProduct(int id) async {
    if (_cache != null) {
      try {
        final found = _cache!.firstWhere((p) => p.id == id);
        return found;
      } catch (_) {
        // Product not in cache, continue to fetch from inner
      }
    }
    return _inner.getProduct(id);
  }

  @override
  Future<List<ProductEntity>> getProducts() async {
    if (_cache != null && _fresh) return _cache!;
    
    try {
      final data = await _inner.getProducts();
      _cache = data;
      _lastFetch = DateTime.now();
      return data;
    } catch (e) {
      rethrow;
    }
  }

  bool get _categoriesFresh => _categoriesLastFetch != null && DateTime.now().difference(_categoriesLastFetch!) < ttl;

  @override
  Future<List<String>> getCategories() async {
    if (_categoriesCache != null && _categoriesFresh) {
      return _categoriesCache!;
    }
    
    try {
      final data = await _inner.getCategories();
      _categoriesCache = data;
      _categoriesLastFetch = DateTime.now();
      return data;
    } catch (e) {
      rethrow;
    }
  }
}