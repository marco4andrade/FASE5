import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart' as fs;
import 'product_local_mock_source.dart';

/// DataSource remoto que adapta el repositorio externo del paquete fakestore
/// a la interfaz interna [ProductLocalDataSource] usada por la capa de datos.
class ProductRemoteDataSource implements ProductLocalDataSource {
  final fs.ProductRepositoryImpl _repo;
  ProductRemoteDataSource({fs.ProductRepositoryImpl? repository})
    : _repo = repository ?? fs.ProductRepositoryImpl();

  @override
  Future<List<fs.ProductModel>> getProducts() {
    return _repo.getAllProducts();
  }

  @override
  Future<fs.ProductModel?> getProduct(int id) async {
    try {
      return await _repo.getProductById(id);
    } catch (_) {
      return null; // Se mantiene contrato nullable para no romper repositorio interno.
    }
  }

  @override
  Future<List<String>> getCategories() {
    return _repo.getCategories();
  }
}