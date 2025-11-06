import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';
import 'package:fase5/presentation/bloc/product/product_bloc.dart';
import 'package:fase5/presentation/bloc/product/product_event.dart';
import 'category_filter_widget.dart';
import 'products_grid_responsive.dart';

/// Widget específico para el cuerpo de la lista de productos
/// 
/// Responsabilidad única: Organizar filtros, manejo de errores
/// y grid de productos en el layout principal.
class ProductsListBody extends StatelessWidget {
  final List<ProductModel> filteredProducts;
  final List<ProductModel> allProducts;
  final String? categoryFilter;
  final ValueChanged<String?> onCategoryChanged;
  final String? errorMessage;
  final bool isLoading;

  const ProductsListBody({
    super.key,
    required this.filteredProducts,
    required this.allProducts,
    required this.categoryFilter,
    required this.onCategoryChanged,
    this.errorMessage,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (errorMessage != null && allProducts.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          errorMessage!,
                          style: const TextStyle(color: Colors.redAccent),
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.read<ProductBloc>().add(const ProductRefreshRequested()),
                        child: const Text('Reintentar'),
                      ),
                    ],
                  ),
                ),
              CategoryFilterWidget(
                products: allProducts,
                selectedCategory: categoryFilter,
                onCategoryChanged: onCategoryChanged,
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ProductsGridResponsive(
              products: filteredProducts,
              isLoading: isLoading,
              errorMessage: errorMessage,
            ),
          ),
        ),
      ],
    );
  }
}