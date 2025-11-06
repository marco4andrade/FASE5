import 'package:fase5/presentation/features/home/widgets/skeletons/home_mobile_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:fase5/presentation/widgets/app_navigation_drawer.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../bloc/categories/categories_bloc.dart';
import '../../../bloc/categories/categories_state.dart';
import '../widgets/promo_banner_widget.dart';
import '../widgets/products_horizontal_list.dart';
import '../widgets/promo_cards_widgets.dart';

/// Layout móvil para la home page
/// 
/// Responsabilidad única: Organizar elementos de la home
/// optimizados para pantallas móviles con scroll vertical.
class HomeMobileLayout extends StatelessWidget {
  final List<ProductModel> products;
  final Future<void> Function()? onRefresh;

  const HomeMobileLayout({
    super.key,
    required this.products,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Pragma4Text('Inicio', variant: Pragma4TextType.headlineSmall),
        actions: [
          IconButton(
            icon: const Pragma4Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Pragma4Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      drawer: const AppNavigationDrawer(),
      body: RefreshIndicator(
        onRefresh: onRefresh ?? () async {},
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Pragma4Text('Categorías', variant: Pragma4TextType.headlineSmall),
                    const SizedBox(height: 8),
                    BlocBuilder<CategoriesBloc, CategoriesState>(
                      builder: (context, state) {
                        if (state is CategoriesLoading || state is CategoriesInitial) {
                          return Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: List.generate(4, (i) => HomeMobileSkeleton()),
                          );
                        } else if (state is CategoriesError) {
                          return Pragma4AlertMessage(
                            variant: Pragma4AlertVariant.error,
                            message: 'Error al cargar categorías',
                          );
                        } else if (state is CategoriesLoaded) {
                          final categories = state.categories;
                          if (categories.isEmpty) {
                            return const Pragma4Text(
                              'No hay categorías disponibles',
                              variant: Pragma4TextType.bodyMedium,
                            );
                          }
                          return Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final c in categories.take(8))
                                Pragma4Chip(
                                  text: c,
                                  variant: Pragma4ComponentVariant.outline,
                                ),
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
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: PromoBannerWidget(),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Pragma4Text('Destacados', variant: Pragma4TextType.headlineSmall),
                    SizedBox(height: 2),
                    Pragma4Text('Selección recomendada basada en tendencias.', variant: Pragma4TextType.bodySmall),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ProductsHorizontalList(
                  products: products,
                  count: 6,
                  height: 210,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Pragma4Text('Promociones', variant: Pragma4TextType.headlineSmall),
                    SizedBox(height: 2),
                    Pragma4Text('Descuentos activos por tiempo limitado.', variant: Pragma4TextType.bodySmall),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
              sliver: SliverToBoxAdapter(
                child: PromoCardsWidgets.promoMiniRow(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
