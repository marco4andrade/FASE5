import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';
import '../summary/summary_row.dart';
import '../summary/order_items_list.dart';
import '../summary/checkout_actions.dart';

/// Diálogo para mostrar la confirmación del checkout
class CheckoutDialog extends StatelessWidget {
  final List<({ProductModel product, int quantity, double subtotal})> lines;
  final double subtotal;
  final double tax;
  final double grandTotal;

  const CheckoutDialog({
    super.key,
    required this.lines,
    required this.subtotal,
    required this.tax,
    required this.grandTotal,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Pragma4CardComponent(
          padding: const EdgeInsets.all(24),
          title: 'Confirmación de compra',
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              OrderItemsList(lines: lines),
              const SizedBox(height: 16),
              const Pragma4Divider(),
              SummaryRow(label: 'Subtotal', value: '\$${subtotal.toStringAsFixed(2)}'),
              SummaryRow(label: 'Impuestos', value: '\$${tax.toStringAsFixed(2)}'),
              const Pragma4Divider(),
              SummaryRow(
                label: 'Total a pagar',
                value: '\$${grandTotal.toStringAsFixed(2)}',
                emphasize: true,
              ),
              const SizedBox(height: 24),
              const CheckoutActions(),
            ],
          ),
        ),
      ),
    );
  }
}