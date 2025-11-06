import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import '../../../../bloc/cart/cart_bloc.dart';
import '../../../../bloc/cart/cart_event.dart';
import '../dialogs/success_dialog.dart';

/// Widget para las acciones del checkout (botones cancelar/confirmar)
class CheckoutActions extends StatelessWidget {
  const CheckoutActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Pragma4Button(
            text: 'Cancelar',
            variant: Pragma4ComponentVariant.outline,
            onPressed: () => Navigator.pop(context),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Pragma4Button(
            text: 'Confirmar compra',
            variant: Pragma4ComponentVariant.primary,
            onPressed: () => _handlePurchase(context),
          ),
        ),
      ],
    );
  }

  void _handlePurchase(BuildContext context) {
    // Cerrar el diálogo de checkout
    Navigator.pop(context);
    
    // Limpiar el carrito
    context.read<CartBloc>().add(const CartClearRequested());
    
    // Mostrar diálogo de éxito y luego navegar al home
    _showSuccessDialog(context);
  }

  void _showSuccessDialog(BuildContext context) {
    // Guardar referencia al router ANTES de mostrar el diálogo
    final router = GoRouter.of(context);
    
    showDialog(
      context: context,
      barrierDismissible: false, // No permitir cerrar tocando fuera
      builder: (_) => SuccessDialog(
        onClosed: () {
          // Callback original (si se necesita)
        },
        onContinueShopping: () {
          // Navegar usando la referencia guardada
          router.go('/products');
        },
      ),
    );
  }
}