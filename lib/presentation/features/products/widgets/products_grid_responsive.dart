import 'package:flutter/material.dart';
import 'responsive_layout_data.dart';
import 'products_grid.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';

/// Widget específico para grid responsivo de productos
/// 
/// Responsabilidad única: Coordinar el cálculo de layout responsivo
/// y delegar la renderización al widget ProductsGrid.
class ProductsGridResponsive extends StatelessWidget {
  final List<ProductModel> products;
  final bool isLoading;
  final String? errorMessage;

  const ProductsGridResponsive({
    super.key,
    required this.products,
    this.isLoading = false,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final layoutData = ResponsiveLayoutData.fromWidth(constraints.maxWidth);
        
        return ProductsGrid(
          products: products,
          layoutData: layoutData,
          isLoading: isLoading,
          errorMessage: errorMessage,
        );
      },
    );
  }
}