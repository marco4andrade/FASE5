import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:fase5/domain/products/entities/product_entity.dart';
import 'package:fase5/domain/cart/entities/cart_item_entity.dart';
import 'cart_layouts.dart';

/// Widget específico para el cuerpo de la página del carrito
/// 
/// Responsabilidad única: Manejar los diferentes estados del carrito
/// (loading, error, vacío, con items) y renderizar el layout apropiado.
class CartBodyWidget extends StatelessWidget {
  final bool loading;
  final String? error;
  final List<CartItemEntity> items;
  final List<({ProductEntity product, int quantity, double subtotal})> cartLines;
  final double total;
  final int itemsCount;
  final VoidCallback onRetry;

  const CartBodyWidget({
    super.key,
    required this.loading,
    required this.error,
    required this.items,
    required this.cartLines,
    required this.total,
    required this.itemsCount,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (error != null) {
      return Center(
        child: Pragma4CardComponent(
          title: 'Error',
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Pragma4Text(error!),
              const SizedBox(height: 16),
              Pragma4Button(
                text: 'Reintentar',
                onPressed: onRetry,
              ),
            ],
          ),
        ),
      );
    }

    if (items.isEmpty) {
      return const Center(
        child: Pragma4CardComponent(
          title: 'Carrito vacío',
          content: Pragma4Text(
            'Agrega productos desde el catálogo para verlos aquí.',
          ),
        ),
      );
    }

    // Layout responsivo usando LayoutBuilder
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 900) {
          return CartLayouts.wide(
            items: cartLines,
            total: total,
            itemsCount: itemsCount,
          );
        } else {
          return CartLayouts.narrow(
            items: cartLines,
            total: total,
            itemsCount: itemsCount,
          );
        }
      },
    );
  }
}