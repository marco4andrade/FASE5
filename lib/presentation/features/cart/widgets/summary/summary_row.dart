import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';

/// Widget para mostrar una fila del resumen con etiqueta y valor
class SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool emphasize;

  const SummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Pragma4Text(
          label,
          variant: emphasize ? Pragma4TextType.bodyLarge : Pragma4TextType.bodyMedium,
        ),
        Pragma4Text(
          value,
          variant: emphasize ? Pragma4TextType.bodyLarge : Pragma4TextType.bodyMedium,
        ),
      ],
    );
  }
}