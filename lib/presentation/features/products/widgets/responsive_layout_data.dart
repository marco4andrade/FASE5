/// Datos calculados para el layout responsivo de productos
/// 
/// Encapsula la información necesaria para configurar un grid responsivo
/// basado en el ancho disponible de la pantalla.
class ResponsiveLayoutData {
  /// Número de columnas en el grid
  final int crossAxisCount;
  
  /// Altura de la imagen del producto en píxeles
  final double imageHeight;
  
  /// Relación de aspecto para cada card del grid
  final double childAspectRatio;

  const ResponsiveLayoutData({
    required this.crossAxisCount,
    required this.imageHeight,
    required this.childAspectRatio,
  });

  /// Calcula el layout responsivo basado en el ancho disponible
  factory ResponsiveLayoutData.fromWidth(double width) {
    int crossAxisCount = 3;
    if (width < 700) {
      crossAxisCount = 1;
    } else if (width < 1000) {
      crossAxisCount = 2;
    }

    // Cálculo dinámico de altura de imagen
    const horizontalPadding = 32.0; // padding exterior (16 cada lado)
    final spacing = 16.0 * (crossAxisCount - 1);
    final cardWidth = (width - horizontalPadding - spacing) / crossAxisCount;
    
    // Heurística: altura de imagen aproximadamente 55% del ancho de card, con límites
    double imageHeight = cardWidth * 0.55;
    imageHeight = imageHeight.clamp(110, 220);

    // Ajustar aspect ratio basado en imageHeight para mantener proporciones consistentes
    final childAspectRatio = (cardWidth / (imageHeight + 140)).clamp(0.60, 0.90);

    return ResponsiveLayoutData(
      crossAxisCount: crossAxisCount,
      imageHeight: imageHeight,
      childAspectRatio: childAspectRatio,
    );
  }

  @override
  String toString() {
    return 'ResponsiveLayoutData('
        'crossAxisCount: $crossAxisCount, '
        'imageHeight: $imageHeight, '
        'childAspectRatio: $childAspectRatio)';
  }
}