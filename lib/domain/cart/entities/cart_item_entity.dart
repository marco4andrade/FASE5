class CartItemEntity {
  final int productId;
  final int quantity;
  const CartItemEntity({required this.productId, required this.quantity});
  CartItemEntity copyWith({int? productId, int? quantity}) => CartItemEntity(
        productId: productId ?? this.productId,
        quantity: quantity ?? this.quantity,
      );
}
