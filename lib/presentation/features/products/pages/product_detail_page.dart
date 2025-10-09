import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fase5/domain/products/usecases/products_usecases.dart';
import 'package:fase5/domain/products/entities/product_entity.dart';
import 'package:fase5/presentation/bloc/cart/cart_bloc.dart';
import 'package:fase5/presentation/bloc/cart/cart_event.dart';
import 'package:fase5/core/widgets/async_state_view.dart';

class ProductDetailPage extends StatefulWidget {
  final int id;
  const ProductDetailPage({super.key, required this.id});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  ProductEntity? product;
  bool loading = false;
  String? error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      loading = true;
      error = null;
    });
    
    final result = await context.read<GetProductDetail>()(widget.id);
    result.fold(
      (failure) {
        if (mounted) {
          setState(() => error = _getErrorMessage(failure));
        }
      },
      (productEntity) {
        if (mounted) {
          setState(() => product = productEntity);
        }
      },
    );
    
    if (mounted) setState(() => loading = false);
  }

  String _getErrorMessage(failure) {
    // Aquí podrías mapear diferentes tipos de errores a mensajes específicos
    return 'Error cargando producto: ${failure.message}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product?.title ?? 'Detalle')),
      body: AsyncStateView(
        isLoading: loading,
        errorMessage: error,
        isEmpty: !loading && error == null && product == null,
        child: LayoutBuilder(
          builder: (context, c) {
            if (product == null) return const SizedBox.shrink();
            final p = product!;
            final wide = c.maxWidth > 900;
            final image = Pragma4CardComponent(
              imageUrl: p.imageUrl,
              imageFit: BoxFit.contain,
              imageHeight: wide ? 420 : 320,
              title: p.title,
              subtitle: p.category,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Pragma4Badge(text: '⭐ ${p.rating.toStringAsFixed(1)} (${p.ratingCount})'),
                  const SizedBox(height: 8),
                  Pragma4Text('Precio: ${p.price.toStringAsFixed(2)}'),
                ],
              ),
            );
            final details = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Pragma4Text(p.title),
                const SizedBox(height: 12),
                Pragma4Text(p.description),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Pragma4Badge(text: 'Precio ${p.price.toStringAsFixed(2)}'),
                    Pragma4Badge(text: p.category),
                    Pragma4Badge(text: '⭐ ${p.rating} (${p.ratingCount})'),
                  ],
                ),
                const SizedBox(height: 32),
                Pragma4Button(
                  text: 'Agregar al carrito',
                  onPressed: () async {
                    context.read<CartBloc>().add(CartItemAddRequested(productId: p.id));
                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Añadido "${p.title}" al carrito')), 
                    );
                  },
                  variant: Pragma4ComponentVariant.primary,
                ),
              ],
            );
            if (wide) {
              return Padding(
                padding: const EdgeInsets.all(32),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 5, child: image),
                    const SizedBox(width: 40),
                    Expanded(flex: 6, child: SingleChildScrollView(child: details)),
                  ],
                ),
              );
            }
            return ListView(
              padding: const EdgeInsets.all(24),
              children: [image, const SizedBox(height: 24), details],
            );
          },
        ),
      ),
    );
  }
}
