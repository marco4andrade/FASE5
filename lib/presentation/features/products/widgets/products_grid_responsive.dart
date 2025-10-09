import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fase5/domain/products/entities/product_entity.dart';
import 'package:fase5/presentation/bloc/product/product_bloc.dart';
import 'package:fase5/presentation/bloc/product/product_event.dart';
import 'package:fase5/core/widgets/async_state_view.dart';
import 'product_card_item.dart';

/// Widget específico para grid responsivo de productos
/// 
/// Responsabilidad única: Manejar el grid de productos con responsive design,
/// cálculo dinámico de columnas y aspect ratio optimizado.
class ProductsGridResponsive extends StatelessWidget {
  final List<ProductEntity> products;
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
        final responsiveData = _calculateResponsiveLayout(constraints.maxWidth);
        
        return RefreshIndicator(
          onRefresh: () async {
            context.read<ProductBloc>().add(const ProductRefreshRequested());
          },
          child: AsyncStateView(
            isLoading: isLoading && products.isEmpty,
            errorMessage: errorMessage,
            isEmpty: products.isEmpty && !isLoading && errorMessage == null,
            child: GridView.builder(
              padding: const EdgeInsets.only(top: 8),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: responsiveData.crossAxisCount,
                childAspectRatio: responsiveData.childAspectRatio,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) => ProductCardItem(
                product: products[index],
                imageHeight: responsiveData.imageHeight,
              ),
            ),
          ),
        );
      },
    );
  }

  /// Calcula el layout responsivo basado en el ancho disponible
  _ResponsiveLayoutData _calculateResponsiveLayout(double width) {
    int crossAxisCount = 3;
    if (width < 700) {
      crossAxisCount = 1;
    } else if (width < 1000) {
      crossAxisCount = 2;
    }

    // Cálculo dinámico de altura de imagen
    const horizontalPadding = 32.0; // padding exterior (16 cada lado)
    final spacing = 16.0 * (crossAxisCount - 1);
    final cardWidth = (width - horizontalPadding - spacing) / crossAxisCount;
    
    // Heurística: altura de imagen aproximadamente 55% del ancho de card, con límites
    double imageHeight = cardWidth * 0.55;
    imageHeight = imageHeight.clamp(110, 220);

    // Ajustar aspect ratio basado en imageHeight para mantener proporciones consistentes
    final childAspectRatio = (cardWidth / (imageHeight + 140)).clamp(0.60, 0.90);

    return _ResponsiveLayoutData(
      crossAxisCount: crossAxisCount,
      imageHeight: imageHeight,
      childAspectRatio: childAspectRatio,
    );
  }
}

/// Datos calculados para el layout responsivo
class _ResponsiveLayoutData {
  final int crossAxisCount;
  final double imageHeight;
  final double childAspectRatio;

  const _ResponsiveLayoutData({
    required this.crossAxisCount,
    required this.imageHeight,
    required this.childAspectRatio,
  });
}