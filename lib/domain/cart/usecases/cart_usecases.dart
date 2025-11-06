import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';
import '../../../data/cart/repositories/cart_memory_repository.dart';

/// Casos de uso para el carrito de compras
/// Encapsula toda la lógica de negocio del carrito usando CartMemoryRepository
class CartUsecases {
  final CartMemoryRepository _cartRepository;

  CartUsecases() : _cartRepository = CartMemoryRepository();

  /// Obtiene todos los items del carrito
  List<CartProductModel> getCartItems() {
    return _cartRepository.getItems();
  }

  /// Agrega un producto al carrito con la cantidad especificada
  Future<void> addToCart(int productId, {int quantity = 1}) async {
    await _cartRepository.add(productId, quantity: quantity);
  }

  /// Cambia la cantidad de un producto en el carrito
  Future<void> changeQuantity(int productId, int quantity) async {
    await _cartRepository.changeQuantity(productId, quantity);
  }

  /// Remueve un producto específico del carrito
  Future<void> removeFromCart(int productId) async {
    await _cartRepository.remove(productId);
  }

  /// Limpia completamente el carrito
  Future<void> clearCart() async {
    await _cartRepository.clear();
  }

  /// Stream para observar cambios en el carrito
  Stream<List<CartProductModel>> watchCartItems() {
    return _cartRepository.watchItems();
  }

  /// Obtiene la cantidad total de items en el carrito
  int getTotalItems() {
    final items = _cartRepository.getItems();
    return items.fold(0, (total, item) => total + item.quantity);
  }

  /// Verifica si un producto está en el carrito
  bool isProductInCart(int productId) {
    final items = _cartRepository.getItems();
    return items.any((item) => item.productId == productId);
  }

  /// Obtiene la cantidad de un producto específico en el carrito
  int getProductQuantity(int productId) {
    final items = _cartRepository.getItems();
    final item = items.where((item) => item.productId == productId).firstOrNull;
    return item?.quantity ?? 0;
  }
}
