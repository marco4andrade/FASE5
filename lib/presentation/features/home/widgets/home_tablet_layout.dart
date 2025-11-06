import 'package:fase5/presentation/features/home/widgets/skeletons/home_tablet_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:fase5/presentation/widgets/app_navigation_drawer.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';
import '../widgets/promo_banner_widget.dart';
import '../widgets/products_horizontal_list.dart';
import '../widgets/products_grid_widget.dart';
import '../widgets/promo_cards_widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../bloc/categories/categories_bloc.dart';
import '../../../bloc/categories/categories_state.dart';

/// Layout tablet para la home page
/// 
/// Responsabilidad única: Organizar elementos de la home
/// optimizados para pantallas tablet con layout de 2 columnas.
class HomeTabletLayout extends StatelessWidget {
  final List<ProductModel> products;
  final Future<void> Function()? onRefresh;

  const HomeTabletLayout({
    super.key,
    required this.products,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio')),
      drawer: const AppNavigationDrawer(),
      body: Row(
        children: [
          Expanded(
            flex: 5,
            child: RefreshIndicator(
              onRefresh: onRefresh ?? () async {},
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  const PromoBannerWidget(height: 180),
                  const SizedBox(height: 32),
                  const Pragma4Text('Destacados', variant: Pragma4TextType.headlineSmall),
                  const SizedBox(height: 16),
                  ProductsHorizontalList(
                    products: products,
                    count: 8,
                    height: 250,
                  ),
                  const SizedBox(height: 32),
                  const Pragma4Text('Explora Categorías', variant: Pragma4TextType.headlineSmall),
                  const SizedBox(height: 12),
                  BlocBuilder<CategoriesBloc, CategoriesState>(
                    builder: (context, state) {
                      if (state is CategoriesLoading || state is CategoriesInitial) {
                        return Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: List.generate(6, (i) => HomeTabletSkeleton()),
                        );
                      } else if (state is CategoriesError) {
                        return Text(
                          'Error al cargar categorías',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Theme.of(context).colorScheme.error,
                              ),
                        );
                      } else if (state is CategoriesLoaded) {
                        final categories = state.categories;
                        if (categories.isEmpty) return const Text('No hay categorías disponibles');
                        return Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final c in categories) Chip(label: Text(c)),
                          ],
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Pragma4Text('Promociones', variant: Pragma4TextType.headlineSmall),
                  const SizedBox(height: 12),
                  PromoCardsWidgets.promoMiniGrid(),
                  const SizedBox(height: 32),
                  const Pragma4Text('Top Ventas', variant: Pragma4TextType.headlineSmall),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ProductsGridWidget(
                      products: products,
                      crossAxisCount: 2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
