# Dependency Injection Architecture

Esta carpeta contiene la configuración de inyección de dependencias de la aplicación, organizada siguiendo los principios de **Clean Architecture**.

## 📁 Estructura

```
core/di/
├── dependency_injection.dart         # Orquestador principal
├── data_layer_providers.dart        # Capa de datos
├── domain_layer_providers.dart      # Capa de dominio
└── presentation_layer_providers.dart # Capa de presentación
```

## 🏗️ Arquitectura de Capas

### 1. **Data Layer** (`data_layer_providers.dart`)
Configuración de:
- **Data Sources**: APIs externas, bases de datos locales
- **Repository Implementations**: Implementaciones concretas de repositorios

### 2. **Domain Layer** (`domain_layer_providers.dart`)
Configuración de:
- **Repository Abstractions**: Interfaces de repositorios
- **Use Cases**: Lógica de negocio de la aplicación

### 3. **Presentation Layer** (`presentation_layer_providers.dart`)
Configuración de:
- **BLoCs**: Gestión de estado con patrón BLoC
- **State Management**: Configuración de estados reactivos

## 🔄 Flujo de Dependencias

```
Data Layer → Domain Layer → Presentation Layer
     ↓             ↓              ↓
Data Sources → Use Cases → BLoCs → UI
```

## 🎯 Beneficios

- **Separación Clara**: Cada capa tiene responsabilidades específicas
- **Testabilidad**: Fácil mock de dependencias por capa
- **Mantenibilidad**: Cambios aislados por funcionalidad
- **Escalabilidad**: Fácil agregar nuevas features
- **Clean Code**: Código organizado y legible

## 📝 Uso

La configuración se importa automáticamente en `main.dart` a través de `AppBootstrap`:

```dart
// main.dart
import 'core/bootstrap/app_bootstrap.dart';

Future<void> main() async {
  await AppBootstrap.initialize();
  runApp(AppBootstrap.createApp());
}
```

## 🔧 Agregar Nuevas Dependencias

### Para agregar un nuevo Use Case:
1. Crear el use case en `/domain`
2. Agregarlo en `domain_layer_providers.dart`

### Para agregar un nuevo BLoC:
1. Crear el BLoC en `/presentation/bloc`
2. Agregarlo en `presentation_layer_providers.dart`

### Para agregar un nuevo Repository:
1. Crear implementación en `/data`
2. Agregar abstracción en `/domain`
3. Configurar en `data_layer_providers.dart` y `domain_layer_providers.dart`