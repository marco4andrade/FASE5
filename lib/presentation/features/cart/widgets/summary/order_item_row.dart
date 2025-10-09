import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';

/// Widget para mostrar una fila de item del pedido
class OrderItemRow extends StatelessWidget {
  final String title;
  final int quantity;
  final double subtotal;

  const OrderItemRow({
    super.key,
    required this.title,
    required this.quantity,
    required this.subtotal,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Pragma4Text(title, variant: Pragma4TextType.bodyLarge),
              Pragma4Text('Cantidad: $quantity', variant: Pragma4TextType.bodySmall),
            ],
          ),
        ),
        Pragma4Text('\$${subtotal.toStringAsFixed(2)}'),
      ],
    );
  }
}