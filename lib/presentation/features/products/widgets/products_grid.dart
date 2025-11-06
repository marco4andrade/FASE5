import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';
import 'package:fase5/presentation/bloc/product/product_bloc.dart';
import 'package:fase5/presentation/bloc/product/product_event.dart';
import 'package:fase5/core/widgets/async_state_view.dart';
import 'product_card_item.dart';
import 'responsive_layout_data.dart';

/// Widget que renderiza el grid de productos con la configuración responsiva
/// 
/// Responsabilidad única: Crear el GridView con los productos usando
/// la configuración de layout proporcionada.
class ProductsGrid extends StatelessWidget {
  final List<ProductModel> products;
  final bool isLoading;
  final String? errorMessage;
  final ResponsiveLayoutData layoutData;

  const ProductsGrid({
    super.key,
    required this.products,
    required this.layoutData,
    this.isLoading = false,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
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
            crossAxisCount: layoutData.crossAxisCount,
            childAspectRatio: layoutData.childAspectRatio,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) => ProductCardItem(
            product: products[index],
            imageHeight: layoutData.imageHeight,
          ),
        ),
      ),
    );
  }
}