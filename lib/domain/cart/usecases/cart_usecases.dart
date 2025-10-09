import '../entities/cart_item_entity.dart';
import '../repositories/cart_repository.dart';

class WatchCartItems {
  final CartRepository repo;
  const WatchCartItems(this.repo);
  Stream<List<CartItemEntity>> call() => repo.watchItems();
}

class AddToCart {
  final CartRepository repo;
  const AddToCart(this.repo);
  Future<void> call(int productId, {int quantity = 1}) => repo.add(productId, quantity: quantity);
}

class ChangeCartQuantity {
  final CartRepository repo;
  const ChangeCartQuantity(this.repo);
  Future<void> call(int productId, int quantity) => repo.changeQuantity(productId, quantity);
}

class ClearCart {
  final CartRepository repo;
  const ClearCart(this.repo);
  Future<void> call() => repo.clear();
}
