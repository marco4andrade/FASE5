import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fase5/presentation/bloc/product/product_bloc.dart';
import 'package:fase5/presentation/bloc/product/product_event.dart';
import 'package:fase5/presentation/bloc/product/product_state.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';
import 'package:fase5/core/widgets/async_state_view.dart';
import 'package:fase5/core/responsive/responsive_layout.dart';
import '../widgets/home_mobile_layout.dart';
import '../widgets/home_tablet_layout.dart';
import '../widgets/home_desktop_layout.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // Ensure load (post frame to avoid setState during build warnings)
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
        final isLoading = state is ProductLoading;
        final error = state is ProductError ? state.userMessage : null;
        final products = switch (state) {
          ProductLoaded(products: final products) => products,
          ProductError(products: final products) => products,
          _ => <ProductModel>[],
        };
        final isEmpty = !isLoading && error == null && products.isEmpty;

        Future<void> onRefresh() async {
          context.read<ProductBloc>().add(const ProductRefreshRequested());
        }

        return AsyncStateView(
            isLoading: isLoading && products.isEmpty,
            errorMessage: error,
            isEmpty: isEmpty,
            child: ResponsiveLayout(
              mobile: (context) => HomeMobileLayout(
                products: products,
                onRefresh: onRefresh,
              ),
              tablet: (context) => HomeTabletLayout(
                products: products,
                onRefresh: onRefresh,
              ),
              desktop: (context) => HomeDesktopLayout(
                products: products,
                onRefresh: onRefresh,
              ),
            ),
        );
      },
    );
  }
}
