import 'dart:async';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';

class CartMemoryRepository {
  final List<CartProductModel> _items = [];
  final _controller = StreamController<List<CartProductModel>>.broadcast();

  void _emit() => _controller.add(List.unmodifiable(_items));

  Future<void> add(int productId, {int quantity = 1}) async {
    final index = _items.indexWhere((e) => e.productId == productId);
    if (index >= 0) {
      final current = _items[index];
      _items[index] = CartProductModel(productId: current.productId, quantity: current.quantity + quantity);
    } else {
      _items.add(CartProductModel(productId: productId, quantity: quantity));
    }
    _emit();
  }

  Future<void> changeQuantity(int productId, int quantity) async {
    final index = _items.indexWhere((e) => e.productId == productId);
    if (index >= 0) {
      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        final current = _items[index];
        _items[index] = CartProductModel(productId: current.productId, quantity: quantity);
      }
      _emit();
    }
  }

  Future<void> clear() async {
    _items.clear();
    _emit();
  }

  List<CartProductModel> getItems() => List.unmodifiable(_items);

  Future<void> remove(int productId) async {
    _items.removeWhere((e) => e.productId == productId);
    _emit();
  }

  Stream<List<CartProductModel>> watchItems() => _controller.stream;
}
