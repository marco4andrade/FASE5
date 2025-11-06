import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';

/// Diálogo para mostrar el éxito de la compra
class SuccessDialog extends StatelessWidget {
  final VoidCallback? onClosed;
  final VoidCallback? onContinueShopping;
  
  const SuccessDialog({super.key, this.onClosed, this.onContinueShopping});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Pragma4CardComponent(
        padding: const EdgeInsets.all(24),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Pragma4Icon(
              Icons.check_circle_outline,
              size: Pragma4ComponentSize.xlarge,
              semanticColor: Colors.green,
            ),
            const SizedBox(height: 16),
            const Pragma4Text(
              '¡Compra exitosa!',
              variant: Pragma4TextType.headlineSmall,
            ),
            const SizedBox(height: 12),
            const Pragma4Text('Recibirás un correo de confirmación.'),
            const SizedBox(height: 24),
            Pragma4Button(
              text: 'Continuar comprando',
              variant: Pragma4ComponentVariant.primary,
              onPressed: () {
                Navigator.pop(context);
                onClosed?.call();
                onContinueShopping?.call();
              },
            ),
          ],
        ),
      ),
    );
  }
}