import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';
import 'package:fase5/presentation/bloc/cart/cart_bloc.dart';
import 'package:fase5/presentation/bloc/cart/cart_event.dart';

/// Widget específico para mostrar un item del carrito
/// 
/// Responsabilidad única: Renderizar un producto en el carrito
/// con sus controles de cantidad y cálculo de subtotal.
class CartItemCard extends StatelessWidget {
  final ProductModel product;
  final int quantity;
  final double subtotal;

  const CartItemCard({
    super.key,
    required this.product,
    required this.quantity,
    required this.subtotal,
  });

  @override
  Widget build(BuildContext context) {
    return Pragma4CardComponent(
      imageUrl: product.imageUrl,
      imageFit: BoxFit.cover,
      imageHeight: 120,
      title: product.title,
      subtitle: product.category,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Pragma4Text('\$${product.price.toStringAsFixed(2)} c/u'),
          const SizedBox(height: 8),
          Row(
            children: [
              IconButton(
                onPressed: quantity > 1
                    ? () => context.read<CartBloc>().add(CartItemQuantityChangeRequested(
                        productId: product.id, 
                        newQuantity: quantity - 1,
                      ))
                    : null,
                icon: const Icon(Icons.remove),
              ),
              Pragma4Badge(text: '$quantity'),
              IconButton(
                onPressed: () => context.read<CartBloc>().add(CartItemQuantityChangeRequested(
                  productId: product.id, 
                  newQuantity: quantity + 1,
                )),
                icon: const Icon(Icons.add),
              ),
              const Spacer(),
              Pragma4Text(
                'Subtotal: \$${subtotal.toStringAsFixed(2)}',
              ),
            ],
          ),
        ],
      ),
    );
  }
}