import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';

abstract class ProductLocalDataSource {
  Future<List<ProductModel>> getProducts();
  Future<ProductModel?> getProduct(int id);
  Future<List<String>> getCategories();
}
