# FASE5 - E-commerce Flutter Application

![Flutter Version](https://img.shields.io/badge/Flutter-3.9.2+-blue.svg)
![Dart Version](https://img.shields.io/badge/Dart-3.9.2+-blue.svg)
![License](https://img.shields.io/badge/License-Private-red.svg)

Una aplicación de comercio electrónico moderna y escalable construida con Flutter, implementando **Clean Architecture** y las mejores prácticas de desarrollo móvil.

## 📱 Descripción del Proyecto

FASE5 es una aplicación de e-commerce completa que ofrece:

- **🛍️ Catálogo de productos** con navegación fluida y búsqueda avanzada
- **🛒 Carrito de compras** con gestión de estado reactiva
- **👤 Autenticación de usuarios** con persistencia de sesión
- **📱 Diseño responsivo** adaptado para móvil, tablet y desktop
- **🎨 Sistema de diseño consistente** usando Atomic Design
- **⚡ Rendimiento optimizado** con manejo eficiente de memoria
- **🌐 Soporte multiplataforma** (iOS, Android, Web, Windows, macOS, Linux)

## 🏗️ Arquitectura

### Clean Architecture

El proyecto implementa **Clean Architecture** de Robert C. Martin, organizado en tres capas principales:

```
lib/
├── 📁 presentation/     # Capa de Presentación
│   ├── features/        # Características por módulo
│   ├── bloc/           # Gestión de estado con BLoC
│   └── widgets/        # Componentes reutilizables
├── 📁 domain/          # Capa de Dominio
│   ├── entities/       # Entidades de negocio
│   ├── repositories/   # Contratos de repositorios
│   └── usecases/       # Casos de uso
├── 📁 data/            # Capa de Datos
│   ├── datasources/    # Fuentes de datos (API, Local)
│   ├── models/         # Modelos de datos
│   └── repositories/   # Implementaciones de repositorios
└── 📁 core/            # Núcleo compartido
    ├── di/             # Inyección de dependencias
    ├── errors/         # Manejo de errores
    ├── routing/        # Navegación
    └── theme/          # Theming y diseño
```

### Principios Aplicados

- **🎯 Separación de responsabilidades**: Cada capa tiene una responsabilidad específica
- **🔄 Inversión de dependencias**: Las capas externas dependen de las internas
- **🧪 Testabilidad**: Arquitectura que facilita unit testing y testing de integración
- **🔧 Mantenibilidad**: Código limpio y bien organizado
- **📈 Escalabilidad**: Estructura preparada para el crecimiento del proyecto

## 🔄 Diagramas de Flujo de la Aplicación

Para una comprensión visual completa de cómo funciona la aplicación, consulta los **diagramas de flujo detallados** en:

### 📋 [`docs/flows.md`](docs/flows.md)

Este documento incluye diagramas interactivos que muestran:

- **🎯 Flujo Principal de Usuario** - Journey completo desde login hasta compra
- **🔐 Flujo de Autenticación** - Login, registro y gestión de sesiones
- **🛍️ Flujo de Productos y Carrito** - Exploración, selección y proceso de compra
- **❌ Flujo de Manejo de Errores** - Sistema robusto de error handling
- **🧭 Flujo de Navegación** - Rutas declarativas con GoRouter
- **🔍 Flujo de Búsqueda** - Búsqueda local optimizada
- **🛒 Flujo del Carrito** - Gestión completa con persistencia
- **📱 Flujo de Responsividad** - Adaptación automática de layouts

Cada diagrama incluye **explicaciones detalladas** para facilitar el entendimiento técnico y la incorporación de nuevos desarrolladores al proyecto.

## 📦 Gestión de Dependencias

### Paquetes Principales

| Paquete | Versión | Propósito |
|---------|---------|-----------|
| **`flutter_bloc`** | ^8.1.3 | Gestión de estado reactiva siguiendo el patrón BLoC |
| **`dartz`** | ^0.10.1 | Programación funcional, manejo de Either<Failure, Success> |
| **`equatable`** | ^2.0.5 | Comparación de objetos para optimización de rendimiento |
| **`go_router`** | ^14.0.0 | Navegación declarativa y type-safe |
| **`provider`** | ^6.0.5 | Inyección de dependencias y gestión de providers |
| **`shared_preferences`** | ^2.2.3 | Persistencia local de datos simples |
| **`fakestore_fase3_mandrade`** | ^2.1.0 | API client personalizada para el backend |
| **`fase4_system_design`** | ^1.2.0 | Sistema de diseño basado en Atomic Design |

### Paquetes de Desarrollo

| Paquete | Propósito |
|---------|-----------|
| **`flutter_test`** | Framework de testing nativo de Flutter |
| **`flutter_lints`** | Reglas de análisis estático para código limpio |

## 🔧 Inyección de Dependencias

### Arquitectura de DI

El sistema de inyección de dependencias está organizado por capas usando **Provider**:

```dart
// lib/core/di/dependency_injection.dart
class DependencyInjection {
  static List<SingleChildWidget> get providers => [
    // 1. Capa de datos - Fuentes de datos y implementaciones
    ...DataLayerProviders.providers,
    
    // 2. Capa de dominio - Abstracciones y casos de uso  
    ...DomainLayerProviders.providers,
    
    // 3. Capa de presentación - BLoCs y gestión de estado
    ...PresentationLayerProviders.providers,
  ];
}
```

### Principios de DI

- **🏭 Factory Pattern**: Creación de instancias bajo demanda
- **🔄 Singleton Pattern**: Instancias únicas para servicios compartidos
- **🎯 Scope Management**: Control del ciclo de vida de dependencias
- **🧪 Testability**: Fácil mockeo para testing

## 🚦 Gestión de Estado

### Patrón BLoC

Utilizamos **flutter_bloc** implementando el patrón BLoC (Business Logic Component):

```dart
// Ejemplo de estructura BLoC
class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final GetProductsUseCase _getProducts;
  
  ProductsBloc(this._getProducts) : super(ProductsInitial()) {
    on<LoadProductsEvent>(_onLoadProducts);
  }
  
  Future<void> _onLoadProducts(
    LoadProductsEvent event,
    Emitter<ProductsState> emit,
  ) async {
    emit(ProductsLoading());
    
    final result = await _getProducts();
    
    result.fold(
      (failure) => emit(ProductsError(failure.message)),
      (products) => emit(ProductsLoaded(products)),
    );
  }
}
```

### Estados Reactivos

- **📡 Event-driven**: Eventos disparan cambios de estado
- **🔄 Immutable States**: Estados inmutables para predictibilidad
- **🧵 Stream-based**: Comunicación reactiva entre componentes
- **⚡ Performance**: Rebuilds optimizados con Equatable

## ⚠️ Gestión de Errores

### Arquitectura de Errores

Implementamos un sistema robusto de manejo de errores:

```dart
// lib/core/errors/failures.dart
abstract class Failure {
  final String message;
  const Failure(this.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

class CacheFailure extends Failure {
  const CacheFailure(super.message);
}
```

### Estrategias de Error Handling

- **🎯 Typed Errors**: Errores tipificados por dominio
- **🔄 Either Pattern**: Manejo funcional con `Either<Failure, Success>`
- **📊 Error Logging**: Registro de errores para debugging
- **👤 User-Friendly Messages**: Mensajes apropiados para el usuario
- **🔄 Retry Mechanisms**: Mecanismos de reintento automático

### Flujo de Errores

```
API Error → Repository → UseCase → BLoC → UI State → User Feedback
```

## 🎨 Sistema de Diseño

### Atomic Design

Implementamos **Atomic Design** a través del paquete `fase4_system_design`:

- **⚛️ Atoms**: Elementos básicos (botones, textos, iconos)
- **🧬 Molecules**: Combinaciones simples (search fields, cards)
- **🦠 Organisms**: Componentes complejos (navigation, forms)
- **📄 Templates**: Layouts de página
- **📱 Pages**: Páginas completas

### Componentes Principales

```dart
// Ejemplos de uso del design system
Pragma4Button.primary(
  text: 'Comprar ahora',
  onPressed: () => _handlePurchase(),
)

Pragma4CardComponent(
  title: 'Producto destacado',
  content: ProductInfo(product),
)

Pragma4Text.heading1('Catálogo de productos')
```

## 🚀 Configuración del Proyecto

### Prerrequisitos

- **Flutter SDK**: >= 3.9.2
- **Dart SDK**: >= 3.9.2
- **IDE**: VS Code o Android Studio
- **Git**: Para control de versiones

### Instalación

```bash
# Clonar el repositorio
git clone <repository-url>
cd fase5

# Instalar dependencias
flutter pub get

# Ejecutar en modo debug
flutter run

# Generar build para producción
flutter build apk --release  # Android
flutter build ios --release  # iOS
flutter build web --release  # Web
```

### Variables de Entorno

```bash
# .env (crear en la raíz del proyecto)
API_BASE_URL=https://api.ejemplo.com
API_KEY=tu_api_key_aqui
```

## 📚 Documentación Adicional

- **� Diagramas de flujo completos**: [`docs/flows.md`](docs/flows.md) - Documentación visual detallada de todos los flujos de la aplicación
- **🎨 Guía de diseño**: Sistema de diseño integrado con `fase4_system_design`
- **🔧 API Documentation**: Ver paquete `fakestore_fase3_mandrade`
- **📋 Arquitectura**: Clean Architecture con BLoC pattern documentada en este README

## 🤝 Contribución

### Convenciones de Código

- **📝 Dart conventions**: Seguir las convenciones oficiales de Dart
- **🏗️ Clean Architecture**: Respetar la separación de capas
- **📦 Feature-based**: Organizar código por características
- **🧪 Test coverage**: Mantener cobertura de tests alta

### Git Workflow

```bash
# Crear rama para feature
git checkout -b feature/nueva-funcionalidad

# Commit con mensaje descriptivo
git commit -m "feat: añadir filtros de productos"

# Push y crear PR
git push origin feature/nueva-funcionalidad
```

## 📄 Licencia

Este proyecto es de uso privado. Todos los derechos reservados.

## 👥 Equipo

- **Desarrollo**: Marco Andrade
- **Arquitectura**: Clean Architecture Pattern
- **Diseño**: Atomic Design System

---

*Construido con ❤️ usando Flutter y las mejores prácticas de desarrollo móvil.*
