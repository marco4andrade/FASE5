import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';

/// Widget específico para el banner promocional
/// 
/// Responsabilidad única: Mostrar banner promocional con gradiente
/// y texto personalizable para diferentes secciones de la home.
class PromoBannerWidget extends StatelessWidget {
  final double height;
  final String title;
  final String subtitle;
  final List<Color>? gradientColors;

  const PromoBannerWidget({
    super.key,
    this.height = 120,
    this.title = 'Grandes Ofertas',
    this.subtitle = 'Hasta 50% en categorías seleccionadas',
    this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: gradientColors ?? [const Color(0xff6a11cb), const Color(0xff2575fc)],
        ),
      ),
      padding: const EdgeInsets.all(24),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Pragma4Text(title),
            const SizedBox(height: 8),
            Pragma4Text(subtitle),
          ],
        ),
      ),
    );
  }
}