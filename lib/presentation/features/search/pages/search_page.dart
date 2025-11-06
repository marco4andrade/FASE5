import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';
import 'package:fase5/presentation/bloc/product/product_bloc.dart';
import 'package:fase5/presentation/bloc/product/product_event.dart';
import 'package:fase5/presentation/bloc/product/product_state.dart';
import 'package:fase5/core/widgets/async_state_view.dart';
import 'package:fase5/core/routing/route_paths.dart';
import 'package:go_router/go_router.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String q = '';
  // Productos provienen del ProductBloc.
  late final TextEditingController _controller;
  DateTime _lastInput = DateTime.now();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    // Asegura que el estado global cargue (si no lo hizo aún).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final bloc = context.read<ProductBloc>();
      if (bloc.state is ProductInitial) {
        bloc.add(const ProductLoadRequested());
      }
    });
  }

  List<ProductModel> _filter(List<ProductModel> products) {
    if (q.trim().isEmpty) return products;
    final lower = q.toLowerCase();
    return products
        .where(
          (p) =>
              p.title.toLowerCase().contains(lower) ||
              p.description.toLowerCase().contains(lower),
        )
        .toList();
  }

  void _onChanged(String v) {
    _lastInput = DateTime.now();
    q = v;
    // Pequeño debounce manual (~250ms)
    Future.delayed(const Duration(milliseconds: 260), () {
      final diff = DateTime.now().difference(_lastInput).inMilliseconds;
      if (diff >= 250 && mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) {
        final products = switch (state) {
          ProductLoaded(products: final products) => products,
          ProductError(products: final products) => products,
          _ => <ProductModel>[],
        };
        
        final filtered = _filter(products);
        final isLoading = state is ProductLoading && products.isEmpty;
        final error = state is ProductError ? state.message : null;
        
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              tooltip: 'Volver al catálogo',
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.go(RoutePaths.products),
            ),
            title: TextField(
              controller: _controller,
              autofocus: true,
              decoration: const InputDecoration(hintText: 'Buscar productos...'),
              onChanged: _onChanged,
            ),
            actions: [
              if (q.isNotEmpty)
                IconButton(
                  tooltip: 'Limpiar',
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _controller.clear();
                    setState(() => q = '');
                  },
                ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(40),
              child: Container(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Pragma4Text('Resultados: ${filtered.length}'),
              ),
            ),
          ),
          body: AsyncStateView(
            isLoading: isLoading,
            errorMessage: error,
            isEmpty: !isLoading && error == null && filtered.isEmpty,
            child: filtered.isEmpty
                ? const Center(child: Pragma4Text('Sin resultados'))
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      final p = filtered[i];
                      return Pragma4CardComponent(
                        title: p.title,
                        subtitle: p.category,
                        trailing: Pragma4Badge(text: p.price.toStringAsFixed(2)),
                        onTap: () => context.go(RoutePaths.product(p.id)),
                      );
                    },
                  ),
          ),
        );
      },
    );
  }
}
