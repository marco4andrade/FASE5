import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:go_router/go_router.dart';
import 'package:fase5/core/routing/route_paths.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';

/// Widget específico para grid de productos
/// 
/// Responsabilidad única: Mostrar productos en grid responsivo
/// con navegación al detalle del producto.
class ProductsGridWidget extends StatelessWidget {
  final List<ProductModel> products;
  final int crossAxisCount;
  final int maxItems;
  final double childAspectRatio;

  const ProductsGridWidget({
    super.key,
    required this.products,
    required this.crossAxisCount,
    this.maxItems = 12,
    this.childAspectRatio = 3 / 4,
  });

  @override
  Widget build(BuildContext context) {
    final displayProducts = products.take(maxItems).toList();
    
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: displayProducts.length,
      itemBuilder: (_, i) {
        final product = displayProducts[i];
        return Pragma4CardComponent(
          imageUrl: product.imageUrl,
          imageFit: BoxFit.cover,
          imageHeight: 120,
          title: _truncateTitle(product.title),
          subtitle: product.category,
          content: Align(
            alignment: Alignment.bottomLeft,
            child: Pragma4Text('\$${product.price.toStringAsFixed(2)}'),
          ),
          onTap: () => context.go(RoutePaths.product(product.id)),
        );
      },
    );
  }

  String _truncateTitle(String title) {
    const maxLength = 35;
    if (title.length <= maxLength) {
      return title;
    }
    return '${title.substring(0, maxLength)}...';
  }
}