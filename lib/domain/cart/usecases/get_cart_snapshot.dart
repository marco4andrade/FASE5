import '../entities/cart_item_entity.dart';
import '../repositories/cart_repository.dart';

/// Use case síncrono para obtener un snapshot inmediato del carrito
class GetCartSnapshot {
  final CartRepository repo;
  const GetCartSnapshot(this.repo);
  List<CartItemEntity> call() => repo.getItems();
}
