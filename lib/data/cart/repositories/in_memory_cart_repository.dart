import 'dart:async';
import 'package:fase5/domain/cart/entities/cart_item_entity.dart';
import 'package:fase5/domain/cart/repositories/cart_repository.dart';

class InMemoryCartRepository implements CartRepository {
  final List<CartItemEntity> _items = [];
  final _controller = StreamController<List<CartItemEntity>>.broadcast();

  void _emit() => _controller.add(List.unmodifiable(_items));

  @override
  Future<void> add(int productId, {int quantity = 1}) async {
    final index = _items.indexWhere((e) => e.productId == productId);
    if (index >= 0) {
      final current = _items[index];
      _items[index] = current.copyWith(quantity: current.quantity + quantity);
    } else {
      _items.add(CartItemEntity(productId: productId, quantity: quantity));
    }
    _emit();
  }

  @override
  Future<void> changeQuantity(int productId, int quantity) async {
    final index = _items.indexWhere((e) => e.productId == productId);
    if (index >= 0) {
      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index] = _items[index].copyWith(quantity: quantity);
      }
      _emit();
    }
  }

  @override
  Future<void> clear() async {
    _items.clear();
    _emit();
  }

  @override
  List<CartItemEntity> getItems() => List.unmodifiable(_items);

  @override
  Future<void> remove(int productId) async {
    _items.removeWhere((e) => e.productId == productId);
    _emit();
  }

  @override
  Stream<List<CartItemEntity>> watchItems() => _controller.stream;
}
