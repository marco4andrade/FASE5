import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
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
            onPressed: () {
              Navigator.pop(context);
              _showSuccessDialog(context);
            },
          ),
        ),
      ],
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => const SuccessDialog(),
    );
  }
}