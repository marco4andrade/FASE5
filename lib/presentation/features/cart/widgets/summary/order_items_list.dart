import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';
import 'order_item_row.dart';

/// Widget para mostrar la lista de items del pedido
class OrderItemsList extends StatelessWidget {
  final List<({ProductModel product, int quantity, double subtotal})> lines;

  const OrderItemsList({super.key, required this.lines});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: Scrollbar(
        child: ListView.separated(
          itemCount: lines.length,
          separatorBuilder: (_, __) => const Pragma4Divider(),
          itemBuilder: (_, i) {
            final line = lines[i];
            return OrderItemRow(
              title: line.product.title,
              quantity: line.quantity,
              subtotal: line.subtotal,
            );
          },
        ),
      ),
    );
  }
}