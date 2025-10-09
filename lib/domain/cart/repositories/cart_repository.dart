import '../entities/cart_item_entity.dart';

abstract class CartRepository {
  Stream<List<CartItemEntity>> watchItems();
  List<CartItemEntity> getItems();
  Future<void> add(int productId, {int quantity = 1});
  Future<void> remove(int productId);
  Future<void> changeQuantity(int productId, int quantity);
  Future<void> clear();
}
