import 'package:flutter/material.dart';
import 'package:fase4_system_design/fase4_system_design.dart';
import 'package:fase5/presentation/widgets/app_navigation_drawer.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Pragma4Text('Soporte & Contacto', variant: Pragma4TextType.headlineSmall),
      ),
      drawer: const AppNavigationDrawer(),
      body: LayoutBuilder(
        builder: (context, c) {
          final wide = c.maxWidth > 900;
          final faq = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Pragma4Text('Preguntas Frecuentes'),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Pragma4CardComponent(
                  title: '¿Cómo realizo un pedido?',
                  content: const Pragma4Text(
                    'Explora productos, agrégalos al carrito y confirma el checkout.',
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Pragma4CardComponent(
                  title: 'Métodos de pago',
                  content: const Pragma4Text(
                    'Aceptamos tarjetas y otros métodos (placeholder).',
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Pragma4CardComponent(
                  title: 'Devoluciones',
                  content: const Pragma4Text('Dentro de 30 días con empaque original.'),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Pragma4CardComponent(
                  title: 'Seguimiento',
                  content: const Pragma4Text('Recibirás emails automáticos.'),
                ),
              ),
            ],
          );
          final contact = Pragma4CardComponent(
            title: 'Contacto',
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Pragma4Text('Email: soporte@mi-tienda.com'),
                SizedBox(height: 8),
                Pragma4Text('Tel: +34 600 000 000'),
                SizedBox(height: 8),
                Pragma4Text('Horario: Lun-Vie 9:00 - 18:00'),
              ],
            ),
          );
          if (wide) {
            return Padding(
              padding: const EdgeInsets.all(32),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 6, child: faq),
                  const SizedBox(width: 32),
                  Expanded(flex: 4, child: contact),
                ],
              ),
            );
          }
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [faq, const SizedBox(height: 32), contact],
          );
        },
      ),
    );
  }
}

