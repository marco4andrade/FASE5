import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';
import 'summary/summary_row.dart';
import 'dialogs/checkout_dialog.dart';
import 'dialogs/clear_cart_dialog.dart';

/// Widget específico para el resumen del carrito
///
/// Mostrar totales, impuestos y botones de acción
/// del carrito de compras.
class CartSummaryCard extends StatelessWidget {
  final double total;
  final int itemsCount;
  final List<({ProductModel product, int quantity, double subtotal})> lines;

  const CartSummaryCard({
    super.key,
    required this.total,
    required this.itemsCount,
    required this.lines,
  });

  @override
  Widget build(BuildContext context) {
    final tax = total * 0.15; // 15% de impuestos
    final grandTotal = total + tax;

    return Pragma4CardComponent(
      title: 'Resumen del carrito',
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SummaryRow(
            label: 'Items:',
            value: '$itemsCount',
          ),
          const SizedBox(height: 8),
          SummaryRow(
            label: 'Subtotal:',
            value: '\$${total.toStringAsFixed(2)}',
          ),
          const SizedBox(height: 8),
          SummaryRow(
            label: 'Impuestos (15%):',
            value: '\$${tax.toStringAsFixed(2)}',
          ),
          const Pragma4Divider(),
          SummaryRow(
            label: 'Total:',
            value: '\$${grandTotal.toStringAsFixed(2)}',
            emphasize: true,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: Pragma4Button(
              text: 'Proceder al checkout',
              variant: Pragma4ComponentVariant.primary,
              onPressed: () => _showCheckoutModal(context, grandTotal, tax),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: Pragma4Button(
              text: 'Vaciar carrito',
              variant: Pragma4ComponentVariant.outline,
              onPressed: () => _showClearCartDialog(context),
            ),
          ),
        ],
      ),
    );
  }

  void _showCheckoutModal(BuildContext context, double grandTotal, double tax) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => CheckoutDialog(
        lines: lines,
        subtotal: total,
        tax: tax,
        grandTotal: grandTotal,
      ),
    );
  }

  void _showClearCartDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => ClearCartDialog(),
    );
  }
}
