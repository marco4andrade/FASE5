import 'package:provider/single_child_widget.dart';
import 'data_layer_providers.dart';
import 'domain_layer_providers.dart';
import 'presentation_layer_providers.dart';

/// Configuración centralizada de inyección de dependencias
/// 
/// Responsabilidad única: Orquestar todas las dependencias de la aplicación
/// 
class DependencyInjection {
  
  /// Configura todos los providers de la aplicación organizados por capas
  static List<SingleChildWidget> get providers => [
    // 1. Capa de datos - Fuentes de datos y implementaciones
    ...DataLayerProviders.providers,
    
    // 2. Capa de dominio - Abstracciones y casos de uso
    ...DomainLayerProviders.providers,
    
    // 3. Capa de presentación - BLoCs y gestión de estado
    ...PresentationLayerProviders.providers,
  ];
}