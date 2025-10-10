import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart' as fs;
import 'product_local_mock_source.dart';

/// DataSource remoto que adapta el repositorio externo del paquete fakestore
/// a la interfaz interna [ProductLocalDataSource] usada por la capa de datos.
/// 
/// IMPORTANTE: El paquete v2.2.0 ahora devuelve Either<Failure,T> en lugar de lanzar excepciones.
/// Este adaptador convierte Either a valores simples o excepciones para mantener
/// la interfaz original del datasource.
class ProductRemoteDataSource implements ProductLocalDataSource {
  final fs.ProductRepositoryImpl _repo;
  ProductRemoteDataSource({fs.ProductRepositoryImpl? repository})
    : _repo = repository ?? fs.ProductRepositoryImpl(dataSource: fs.FakeStoreRemoteDataSource());

  @override
  Future<List<fs.ProductModel>> getProducts() async {
    final either = await _repo.getAllProducts();
    return either.fold(
      (failure) => throw Exception('Error al obtener productos: ${failure.toString()}'),
      (products) => products,
    );
  }

  @override
  Future<fs.ProductModel?> getProduct(int id) async {
    try {
      final either = await _repo.getProductById(id);
      return either.fold(
        (failure) => null, // Mantener contrato nullable para no romper repositorio interno
        (product) => product,
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<String>> getCategories() async {
    final either = await _repo.getCategories();
    return either.fold(
      (failure) => throw Exception('Error al obtener categorías: ${failure.toString()}'),
      (categories) => categories,
    );
  }
}