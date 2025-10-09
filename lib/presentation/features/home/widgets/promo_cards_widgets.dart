import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';

/// Widgets específicos para mini promociones
/// 
/// Responsabilidad única: Mostrar mini cards promocionales
/// en diferentes layouts (row, grid, column).
class PromoCardsWidgets {
  /// Mini card promocional reutilizable
  static Widget miniPromoCard(String title, String subtitle) {
    return Pragma4CardComponent(
      title: title,
      subtitle: subtitle,
      content: const SizedBox.shrink(),
    );
  }

  /// Layout en fila horizontal para mini promociones
  static Widget promoMiniRow({
    List<({String title, String subtitle})>? promos,
  }) {
    final defaultPromos = promos ?? [
      (title: 'Envío Gratis', subtitle: 'Pedidos > 50€'),
      (title: 'Nuevas Llegadas', subtitle: 'Explora ahora'),
      (title: 'Regalos', subtitle: 'Ideas para todos'),
    ];

    return Row(
      children: defaultPromos
          .map((promo) => Expanded(
                child: miniPromoCard(promo.title, promo.subtitle),
              ))
          .expand((widget) => [widget, const SizedBox(width: 12)])
          .take(defaultPromos.length * 2 - 1) // Remove last spacer
          .toList(),
    );
  }

  /// Layout en grid para mini promociones
  static Widget promoMiniGrid({
    List<({String title, String subtitle})>? promos,
    int crossAxisCount = 2,
    double childAspectRatio = 2.6,
  }) {
    final defaultPromos = promos ?? [
      (title: 'Outlet', subtitle: 'Hasta -70%'),
      (title: 'Sostenible', subtitle: 'Colección eco'),
      (title: 'Pagos', subtitle: 'Seguros & rápidos'),
      (title: 'Atención', subtitle: '24/7 soporte'),
    ];

    return GridView.count(
      crossAxisCount: crossAxisCount,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: childAspectRatio,
      children: defaultPromos
          .map((promo) => miniPromoCard(promo.title, promo.subtitle))
          .toList(),
    );
  }

  /// Layout en columna vertical para mini promociones
  static Widget promoMiniColumn({
    List<({String title, String subtitle})>? promos,
  }) {
    final defaultPromos = promos ?? [
      (title: 'Outlet', subtitle: 'Hasta -70%'),
      (title: 'Sostenible', subtitle: 'Colección eco'),
      (title: 'Pagos', subtitle: 'Seguros'),
      (title: 'Atención', subtitle: '24/7'),
    ];

    return Column(
      children: defaultPromos
          .map((promo) => miniPromoCard(promo.title, promo.subtitle))
          .expand((widget) => [widget, const SizedBox(height: 12)])
          .take(defaultPromos.length * 2 - 1) // Remove last spacer
          .toList(),
    );
  }
}