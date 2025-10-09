import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:fase5/domain/products/usecases/products_usecases.dart';
import 'package:fase5/domain/cart/entities/cart_item_entity.dart';
import 'package:fase5/domain/products/entities/product_entity.dart';
import 'package:fase5/presentation/bloc/cart/cart_bloc.dart';
import 'package:fase5/presentation/bloc/cart/cart_state.dart';
import 'package:fase5/presentation/bloc/cart/cart_event.dart';
import 'package:fase5/presentation/widgets/app_navigation_drawer.dart';
import '../widgets/cart_body_widget.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});
  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<ProductEntity> products = [];
  bool loading = false;
  String? error;

  @override
  void initState() {
    super.initState();
    _primeProducts(); // Esto ahora carga productos Y el carrito
  }

  Future<void> _primeProducts() async {
    setState(() {
      loading = true;
      error = null;
    });
    
    final result = await context.read<GetProducts>()();
    result.fold(
      (failure) {
        if (mounted) {
          setState(() => error = 'Error cargando productos: ${failure.message}');
        }
      },
      (productList) {
        if (mounted) {
          setState(() => products = productList);
          // Solo cargar el carrito después de que los productos estén listos
          context.read<CartBloc>().add(const CartLoadRequested());
        }
      },
    );
    
    if (mounted) setState(() => loading = false);
  }

  ProductEntity _find(int id) => products.firstWhere(
    (p) => p.id == id,
    orElse: () => const ProductEntity(
      id: -1,
      title: 'Desconocido',
      price: 0,
      description: '',
      category: '',
      imageUrl: '',
      rating: 0,
      ratingCount: 0,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, cartState) {
        final items = switch (cartState) {
          CartLoaded(items: final items) => items,
          CartLoading(items: final items) => items,
          CartError(items: final items) => items,
          CartInitial() => <CartItemEntity>[],
          _ => <CartItemEntity>[],
        };

        // Transformar items del carrito en datos necesarios para el UI
        final cartLines = items.map((item) {
          final product = _find(item.productId);
          final subtotal = product.id == -1 ? 0.0 : product.price * item.quantity;
          return (product: product, quantity: item.quantity, subtotal: subtotal);
        }).toList();

        // Calcular totales
        final total = cartLines.fold<double>(0, (sum, line) => sum + line.subtotal);
        final itemsCount = cartLines.fold<int>(
          0,
          (sum, line) => sum + line.quantity,
        );

        final cartError = cartState is CartError ? cartState.message : null;
        final displayError = cartError ?? error;

        return Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                const Pragma4Text('Carrito', variant: Pragma4TextType.headlineSmall),
                if (itemsCount > 0) ...[
                  const SizedBox(width: 8),
                  Pragma4Badge(
                    text: '$itemsCount',
                    variant: Pragma4ComponentVariant.primary,
                  ),
                ],
              ],
            ),
            actions: [
              if (items.isNotEmpty)
                IconButton(
                  tooltip: 'Vaciar carrito',
                  onPressed: () => context.read<CartBloc>().add(const CartClearRequested()),
                  icon: const Pragma4Icon(Icons.delete_outline),
                ),
            ],
          ),
          drawer: const AppNavigationDrawer(),
          body: CartBodyWidget(
            loading: loading || cartState is CartLoading,
            error: displayError,
            items: items,
            cartLines: cartLines,
            total: total,
            itemsCount: itemsCount,
            onRetry: _primeProducts,
          ),
        );
      },
    );
  }
}
