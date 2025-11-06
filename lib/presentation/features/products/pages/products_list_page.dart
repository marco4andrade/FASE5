import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:fase5/core/routing/route_paths.dart';
import 'package:fase5/presentation/bloc/product/product_bloc.dart';
import 'package:fase5/presentation/bloc/product/product_event.dart';
import 'package:fase5/presentation/bloc/product/product_state.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';
import 'package:fase5/presentation/widgets/app_navigation_drawer.dart';
import '../widgets/products_list_body.dart';

class ProductsListPage extends StatefulWidget {
  const ProductsListPage({super.key});
  @override
  State<ProductsListPage> createState() => _ProductsListPageState();
}

class _ProductsListPageState extends State<ProductsListPage> {
  String? categoryFilter;

  @override
  void initState() {
    super.initState();
    // Ensure products are loaded
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final bloc = context.read<ProductBloc>();
      if (bloc.state is ProductInitial) {
        bloc.add(const ProductLoadRequested());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) {
        final allProducts = switch (state) {
          ProductLoaded(products: final products) => products,
          ProductError(products: final products) => products,
          _ => <ProductModel>[],
        };
        
        // Filtrar productos por categoría
        final filteredProducts = allProducts.where((product) {
          return categoryFilter == null || product.category == categoryFilter;
        }).toList();

        return Scaffold(
          appBar: AppBar(
            title: const Pragma4Text('Catálogo', variant: Pragma4TextType.headlineSmall),
            actions: [
              IconButton(
                tooltip: 'Buscar',
                onPressed: () => GoRouter.of(context).go(RoutePaths.search),
                icon: const Pragma4Icon(Icons.search),
              ),
            ],
          ),
          drawer: const AppNavigationDrawer(),
          body: ProductsListBody(
            filteredProducts: filteredProducts,
            allProducts: allProducts,
            categoryFilter: categoryFilter,
            onCategoryChanged: (category) => setState(() => categoryFilter = category),
            errorMessage: state is ProductError ? state.message : null,
            isLoading: state is ProductLoading && allProducts.isEmpty,
          ),
        );
      },
    );
  }
}
