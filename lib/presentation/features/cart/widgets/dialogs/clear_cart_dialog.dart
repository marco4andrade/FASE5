import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:fase5/presentation/bloc/cart/cart_bloc.dart';
import 'package:fase5/presentation/bloc/cart/cart_event.dart';

/// Diálogo para confirmar el vaciado del carrito
class ClearCartDialog extends StatelessWidget {
  const ClearCartDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Pragma4Text('Confirmar'),
      content: const Pragma4Text('¿Estás seguro de que quieres vaciar el carrito?'),
      actions: [
        Pragma4Button(
          text: 'Cancelar',
          variant: Pragma4ComponentVariant.ghost,
          onPressed: () => Navigator.pop(context),
        ),
        Pragma4Button(
          text: 'Vaciar',
          variant: Pragma4ComponentVariant.danger,
          onPressed: () {
            context.read<CartBloc>().add(const CartClearRequested());
            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}