import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:go_router/go_router.dart';
import 'package:fase5/core/routing/route_paths.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';

/// Widget específico para mostrar un producto individual
/// 
/// Responsabilidad única: Renderizar la información de un producto
/// en formato card con imagen, rating, precio y navegación.
class ProductCardItem extends StatelessWidget {
  final ProductModel product;
  final double imageHeight;

  const ProductCardItem({
    super.key,
    required this.product,
    required this.imageHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Pragma4CardComponent(
      title: product.title,
      subtitle: product.category,
      imageUrl: product.imageUrl,
      imageFit: BoxFit.contain,
      imageHeight: imageHeight,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Pragma4Badge(
            text: '⭐ ${product.rating.rate.toStringAsFixed(1)} (${product.rating.count})',
          ),
          const SizedBox(height: 8),
          Pragma4Text('Precio: \$${product.price.toStringAsFixed(2)}'),
        ],
      ),
      onTap: () => context.go(RoutePaths.product(product.id)),
    );
  }
}