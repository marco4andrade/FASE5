import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';

/// Widget genérico para representar estados de carga / error / vacío / contenido.
class AsyncStateView extends StatelessWidget {
  final bool isLoading;
  final String? errorMessage;
  final bool isEmpty;
  final Widget child;
  final VoidCallback? onRetry;

  const AsyncStateView({
    super.key,
    required this.isLoading,
    required this.errorMessage,
    required this.isEmpty,
    required this.child,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: Pragma4Loader());
    }
    if (errorMessage != null) {
      return Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Pragma4AlertMessage(
                title: 'Error',
                message: errorMessage!,
                variant: Pragma4AlertVariant.error,
              ),
              const SizedBox(height: 16),
              if (onRetry != null)
                Pragma4Button(
                  text: 'Reintentar',
                  onPressed: onRetry!,
                  variant: Pragma4ComponentVariant.primary,
                ),
            ],
          ),
        ),
      );
    }
    if (isEmpty) {
      return Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Pragma4CardComponent(
            title: 'Sin resultados',
            content: const Pragma4Text('No hay datos para mostrar'),
          ),
        ),
      );
    }
    return child;
  }
}
