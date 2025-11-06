import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:go_router/go_router.dart';
import 'package:fase5/core/routing/route_paths.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';

/// Widget específico para lista horizontal de productos
/// 
/// Responsabilidad única: Mostrar productos en scroll horizontal
/// con navegación al detalle del producto.
class ProductsHorizontalList extends StatelessWidget {
  final List<ProductModel> products;
  final int count;
  final double height;

  const ProductsHorizontalList({
    super.key,
    required this.products,
    this.count = 5,
    this.height = 200,
  });

  @override
  Widget build(BuildContext context) {
    final displayProducts = products.take(count).toList();
    
    return SizedBox(
      height: height * 0.85, // un poco más compacto
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: displayProducts.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, i) {
          final p = displayProducts[i];
          const maxChars = 38; // límite aproximado para evitar overflow
      final displayTitle = p.title.length > maxChars
        ? '${p.title.substring(0, maxChars - 3).trimRight()}...'
        : p.title;
          return ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 150, maxWidth: 180),
            child: Pragma4CardComponent(
              title: displayTitle,
              content: Padding(
                padding: const EdgeInsets.only(top: 4),
                    child: Pragma4Text(
                      '\$${p.price.toStringAsFixed(2)}',
                      variant: Pragma4TextType.bodyLarge,
                    ),
              ),
              onTap: () => context.go(RoutePaths.product(p.id)),
            ),
          );
        },
      ),
    );
  }
}