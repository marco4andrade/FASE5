import 'package:flutter/material.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';
import 'cart_item_card.dart';
import 'cart_summary_card.dart';

/// Layouts responsivos para el carrito
/// 
/// Responsabilidad única: Organizar la disposición de elementos
/// según el tamaño de pantalla (wide/narrow).
class CartLayouts {
  /// Layout para pantallas anchas (>900px)
  /// Muestra lista de items a la izquierda y resumen a la derecha
  static Widget wide({
    required List<({ProductModel product, int quantity, double subtotal})> items,
    required double total,
    required int itemsCount,
  }) {
    final itemsList = ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, i) => CartItemCard(
        product: items[i].product,
        quantity: items[i].quantity,
        subtotal: items[i].subtotal,
      ),
    );

    return Row(
      children: [
        Expanded(
          flex: 7,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: itemsList,
          ),
        ),
        const VerticalDivider(width: 1),
        Expanded(
          flex: 4,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: SingleChildScrollView(
              child: CartSummaryCard(
                total: total,
                itemsCount: itemsCount,
                lines: items,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Layout para pantallas angostas (≤900px)
  /// Muestra lista arriba y resumen abajo
  static Widget narrow({
    required List<({ProductModel product, int quantity, double subtotal})> items,
    required double total,
    required int itemsCount,
  }) {
    final itemsList = ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, i) => CartItemCard(
        product: items[i].product,
        quantity: items[i].quantity,
        subtotal: items[i].subtotal,
      ),
    );

    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: itemsList,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: CartSummaryCard(
            total: total,
            itemsCount: itemsCount,
            lines: items,
          ),
        ),
      ],
    );
  }
}