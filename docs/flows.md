# Flujos principales de la app FASE5

Este documento describe de manera visual y detallada cómo fluye la información en la aplicación de e-commerce FASE5, cubriendo todos los aspectos desde autenticación hasta checkout, siguiendo la arquitectura Clean Architecture implementada.

## 🎯 Visión General del Sistema

### Flujo Principal de la Aplicación

```mermaid
graph TD
    A[🚀 Inicio de App] --> B{🔐 ¿Usuario autenticado?}
    B -->|✅ Sí| C[🏠 Home - Catálogo]
    B -->|❌ No| D[📱 Login/Registro]
    
    D --> E[✅ Autenticación exitosa]
    E --> C
    
    C --> F[🛍️ Explorar productos]
    F --> G[📱 Lista de productos]
    G --> H[🔍 Ver detalle producto]
    H --> I[🛒 Agregar al carrito]
    
    I --> J[📋 Ver carrito]
    J --> K{🛒 ¿Carrito tiene items?}
    K -->|❌ Vacío| L[📝 Mensaje: Carrito vacío]
    K -->|✅ Con items| M[💳 Proceder al checkout]
    
    M --> N[📋 Revisar pedido]
    N --> O[✅ Confirmar compra]
    O --> P[🎉 Compra exitosa]
    P --> Q[🔄 Limpiar carrito]
    Q --> C
    
    C --> R[👤 Perfil usuario]
    R --> S[⚙️ Configuraciones]
    S --> T[🚪 Cerrar sesión]
    T --> D

    style A fill:#e1f5fe
    style P fill:#c8e6c9
    style D fill:#fff3e0
    style M fill:#f3e5f5
```

**📋 Explicación:** Este es el flujo principal que sigue cualquier usuario de la aplicación. Comienza verificando si tiene una sesión activa, lo guía através del catálogo de productos, le permite agregar items al carrito y finalizar con una compra exitosa.

---

## 🔐 Flujo de Autenticación Completo

### Login y Registro de Usuarios

```mermaid
graph TD
    A[📱 Pantalla de Login] --> B{🔑 Acción del usuario}
    B -->|🔑 Iniciar sesión| C[📝 Validar formulario]
    B -->|👤 Registrarse| D[📋 Formulario registro]
    B -->|👻 Invitado| E[🏠 Continuar sin cuenta]
    
    C --> F{✅ ¿Datos válidos?}
    F -->|❌ No| G[🚨 Mostrar errores de validación]
    G --> A
    F -->|✅ Sí| H[🌐 Enviar credenciales a API]
    
    H --> I{📡 ¿Respuesta de servidor?}
    I -->|❌ Error| J[🚨 Error de red/credenciales]
    I -->|✅ Éxito| K[🔑 Recibir JWT token]
    
    J --> A
    K --> L{💾 ¿Recordar sesión?}
    L -->|✅ Sí| M[💾 Guardar en SharedPreferences]
    L -->|❌ No| N[🧠 Solo en memoria]
    
    M --> O[🔄 AuthBloc: AuthAuthenticated]
    N --> O
    O --> P[🏠 Navegar a Home]
    
    D --> Q[📝 Validar datos de registro]
    Q --> R{✅ ¿Registro válido?}
    R -->|❌ No| S[🚨 Errores de validación]
    S --> A
    R -->|✅ Sí| T[🌐 Crear cuenta en API]
    T --> U{📋 ¿Cuenta creada?}
    U -->|❌ Error| V[🚨 Error en registro]
    U -->|✅ Éxito| W[✅ Registro exitoso]
    V --> A
    W --> X[🔄 Auto-login opcional]
    X --> K

    style K fill:#c8e6c9
    style O fill:#c8e6c9
    style W fill:#c8e6c9
```

**📋 Explicación del Flujo de Autenticación:**

1. **Punto de entrada:** El usuario llega a la pantalla de login donde puede elegir entre tres opciones
2. **Validación local:** Antes de enviar datos al servidor, se valida el formulario localmente
3. **Comunicación con API:** Si los datos son válidos, se envían al servidor para autenticación
4. **Gestión de sesión:** Dependiendo de la preferencia del usuario, el token se guarda permanentemente o temporalmente
5. **Actualización de estado:** El AuthBloc actualiza el estado global de autenticación
6. **Navegación automática:** GoRouter detecta el cambio de estado y redirige al Home

---

## 🛍️ Flujo de Productos y Carrito de Compras

### Exploración y Compra de Productos

```mermaid
graph TD
    A[🏠 Home Page] --> B[🔄 ProductsBloc: LoadProducts]
    B --> C[⚙️ GetProductsUseCase]
    C --> D[📦 ProductsRepository]
    D --> E[🌐 API DataSource]
    
    E --> F{📡 ¿Respuesta exitosa?}
    F -->|❌ Error| G[🚨 ProductsError State]
    F -->|✅ Éxito| H[📋 ProductsLoaded State]
    
    G --> I[❌ Mostrar mensaje de error]
    H --> J[📱 Grid de productos]
    
    J --> K[👆 Tap en producto]
    K --> L[📄 ProductDetailPage]
    L --> M[🛒 Botón: Agregar al carrito]
    
    M --> N[🔄 CartBloc: AddToCart]
    N --> O[💾 Actualizar estado del carrito]
    O --> P[✅ Producto agregado]
    P --> Q[🔔 Snackbar de confirmación]
    
    Q --> R[🛒 Ir al carrito]
    R --> S[📋 CartPage - Lista de items]
    S --> T{🛒 ¿Carrito tiene productos?}
    T -->|❌ Vacío| U[📝 Mensaje: Tu carrito está vacío]
    T -->|✅ Con items| V[📊 Resumen de pedido]
    
    V --> W[💰 Calcular totales]
    W --> X[💳 Botón: Proceder al pago]
    X --> Y[📋 Modal de checkout]
    
    Y --> Z[👀 Revisar items y precios]
    Z --> AA[✅ Confirmar pedido]
    AA --> BB[⏳ Procesando pago...]
    BB --> CC[🎉 Compra exitosa]
    CC --> DD[🗑️ Vaciar carrito]
    DD --> EE[🏠 Volver al home]

    style CC fill:#c8e6c9
    style P fill:#c8e6c9
    style H fill:#e3f2fd
```

**📋 Explicación del Flujo de Productos:**

1. **Carga inicial:** Al entrar al Home, se dispara automáticamente la carga de productos desde la API
2. **Arquitectura limpia:** Los datos fluyen através de UseCase → Repository → DataSource siguiendo Clean Architecture
3. **Gestión de errores:** Si hay problemas de red, se muestra un mensaje claro al usuario
4. **Exploración visual:** Los productos se muestran en un grid atractivo y responsivo
5. **Detalle de producto:** Al tocar un producto, se navega a una página con información completa
6. **Gestión de carrito:** Los productos se agregan al carrito con feedback visual inmediato
7. **Proceso de compra:** El checkout incluye revisión, cálculo de totales y confirmación final

---

## ❌ Flujo de Manejo de Errores

### Sistema Robusto de Error Handling con Excepciones Nativas

```mermaid
graph TD
    A[🌐 Llamada a API] --> B{📡 ¿Respuesta recibida?}
    B -->|❌ No| C[🚫 NetworkException]
    B -->|✅ Sí| D{📊 ¿Status code OK?}
    
    D -->|✅ 2xx| E[✅ Datos exitosos]
    D -->|⚠️ 4xx| F[🚨 ClientException]
    D -->|💥 5xx| G[🚫 ServerException]
    D -->|⏱️ Timeout| H[⏱️ TimeoutException]
    
    C --> I[� throw NetworkException]
    F --> J[� throw ClientException]
    G --> K[� throw ServerException]
    H --> L[� throw TimeoutException]
    E --> M[✅ return Data]
    
    I --> N[🎯 BLoC catch Exception]
    J --> N
    K --> N
    L --> N
    M --> O[📊 BLoC emite Success State]
    
    N --> P[🚨 UI muestra error específico]
    P --> Q{🔄 ¿Error es recuperable?}
    Q -->|✅ Sí| R[🔁 Botón "Reintentar"]
    Q -->|❌ No| S[🏠 Navegar a página segura]
    
    R --> A
    S --> T[🏠 HomePage]
    
    O --> U[✅ UI actualizada con datos]

    style E fill:#c8e6c9
    style U fill:#c8e6c9
    style N fill:#ffcdd2
    style T fill:#fff3e0
```

**📋 Explicación del Manejo de Errores (Post-Refactorización):**

1. **Detección temprana:** Todos los errores se capturan en el momento de la llamada a la API
2. **Clasificación inteligente:** Los errores se categorizan por tipo usando AppException específicas
3. **🔄 Try/Catch Pattern:** Se usa try/catch nativo de Dart para manejar errores de forma más simple
4. **Propagación limpia:** Las excepciones viajan através de las capas manteniendo el tipo y contexto
5. **Feedback contextual:** Cada tipo de excepción tiene un mensaje específico para el usuario
6. **Recuperación automática:** Para errores temporales, se ofrece la opción de reintentar
7. **Navegación segura:** En errores críticos, se redirige a una página estable


## 🧭 Flujo de Navegación con GoRouter

### Sistema de Rutas Declarativo

```mermaid
graph TD
    A[🚀 App Start] --> B[⚙️ GoRouter Setup]
    B --> C[👂 AuthBloc Stream Listener]
    C --> D{🔐 Estado de autenticación}
    
    D -->|✅ Authenticated| E[🏠 Route: /home]
    D -->|❌ Unauthenticated| F[📱 Route: /login]
    D -->|⏳ Loading| G[⏳ Route: /splash]
    D -->|❓ Unknown| H[⏳ Route: /splash]
    
    E --> I[🏠 HomePage Widget]
    F --> J[📱 LoginPage Widget]
    G --> K[⏳ SplashPage Widget]
    H --> K
    
    I --> L{👆 Navegación del usuario}
    L -->|🛍️ Productos| M[📱 Route: /products]
    L -->|🛒 Carrito| N[📋 Route: /cart]
    L -->|👤 Perfil| O[👤 Route: /profile]
    L -->|📞 Soporte| P[📞 Route: /support]
    
    M --> Q[📱 ProductsListPage]
    Q --> R[👆 Seleccionar producto]
    R --> S[📄 Route: /products/:id]
    S --> T[📱 ProductDetailPage]
    
    N --> U[📋 CartPage]
    U --> V{🛒 Acciones del carrito}
    V -->|💳 Checkout| W[💳 CheckoutDialog]
    V -->|🗑️ Limpiar| X[🗑️ ClearCartDialog]
    
    J --> Y{📝 Acciones de auth}
    Y -->|✅ Login exitoso| Z[🔄 AuthBloc state change]
    Y -->|👤 Ir a registro| AA[📋 Register flow]
    
    Z --> E
    AA --> J
    
    W --> BB[✅ Compra exitosa]
    BB --> CC[🔄 Router redirect]
    CC --> E

    style I fill:#e8f5e8
    style BB fill:#c8e6c9
    style Z fill:#e3f2fd
```

**📋 Explicación del Sistema de Navegación:**

1. **Configuración reactiva:** GoRouter escucha cambios en el AuthBloc para navegación automática
2. **Rutas protegidas:** Según el estado de autenticación, se redirige automáticamente
3. **Estados de transición:** Durante la carga, se muestra una splash screen apropiada
4. **Navegación declarativa:** Las rutas se definen de forma clara y mantenible
5. **Deep linking:** Soporte completo para URLs directas y navegación browser-friendly
6. **Gestión de estado:** La navegación reacciona automáticamente a cambios de estado global
7. **UX fluida:** Sin flickering ni navegación manual, todo es automático y predecible

---

## 🔍 Flujo de Búsqueda de Productos

### Búsqueda Local Optimizada

```mermaid
graph TD
    A[🔍 SearchPage] --> B{📋 ¿Productos cargados?}
    B -->|❌ No| C[🔄 ProductsBloc: LoadProducts]
    B -->|✅ Sí| D[⌨️ Campo de búsqueda activo]
    
    C --> E[📡 Cargar desde API]
    E --> F[✅ Productos disponibles]
    F --> D
    
    D --> G[⌨️ Usuario escribe consulta]
    G --> H[⏱️ Debounce 300ms]
    H --> I[🔍 Filtrar en memoria]
    
    I --> J[📝 Buscar en título]
    J --> K[📝 Buscar en descripción]
    K --> L[📝 Buscar en categoría]
    
    L --> M{📊 ¿Resultados encontrados?}
    M -->|❌ Vacío| N[📭 "No se encontraron productos"]
    M -->|✅ Con resultados| O[📱 Grid de resultados]
    
    O --> P[📊 Mostrar cantidad encontrada]
    P --> Q[👆 Tap en producto]
    Q --> R[📄 ProductDetailPage]
    
    N --> S[💡 Sugerencias de búsqueda]
    S --> T[🔄 Nueva búsqueda]
    T --> G

    style F fill:#c8e6c9
    style O fill:#e3f2fd
    style N fill:#fff3e0
```

**📋 Explicación del Flujo de Búsqueda:**

1. **Carga inteligente:** Solo carga productos si no están ya disponibles en memoria
2. **Búsqueda instantánea:** Usa debounce para evitar búsquedas excesivas mientras se escribe
3. **Filtrado local:** La búsqueda es rápida porque se hace en memoria, no requiere API
4. **Búsqueda amplia:** Busca en título, descripción y categoría para mejores resultados
5. **Feedback visual:** Muestra cantidad de resultados y mensaje cuando no hay coincidencias
6. **UX optimizada:** Navegación fluida desde resultados hacia detalle de producto

---

## 🛒 Flujo Detallado del Carrito

### Gestión Completa del Carrito de Compras

```mermaid
graph TD
    A[🛍️ Página de producto] --> B[🛒 Agregar al carrito]
    B --> C[🔄 CartBloc: AddToCart]
    C --> D[💾 CartRepository: updateCart]
    D --> E[📱 SharedPreferences: persist]
    
    E --> F[✅ Item agregado]
    F --> G[🔔 Feedback visual]
    G --> H[🔢 Actualizar badge contador]
    
    H --> I[📋 Ir a CartPage]
    I --> J{🛒 ¿Carrito tiene items?}
    J -->|❌ Vacío| K[📭 CartEmptyWidget]
    J -->|✅ Con items| L[📋 Lista de productos]
    
    L --> M[📊 CartSummaryCard]
    M --> N[💰 Calcular subtotal]
    N --> O[💸 Calcular impuestos 16%]
    O --> P[💳 Total final]
    
    P --> Q[🛒 Acciones disponibles]
    Q --> R{⚡ Acción del usuario}
    R -->|➕➖ Cambiar cantidad| S[🔄 CartBloc: ChangeQuantity]
    R -->|🗑️ Vaciar carrito| T[🔄 CartBloc: ClearCart]
    R -->|💳 Checkout| U[💳 CheckoutDialog]
    
    S --> V[🔄 Recalcular totales]
    V --> M
    
    T --> W[❓ Confirmar acción]
    W --> X[🗑️ Vaciar completamente]
    X --> K
    
    U --> Y[👀 Revisar pedido final]
    Y --> Z[✅ Confirmar compra]
    Z --> AA[⏳ Procesando...]
    AA --> BB[🎉 SuccessDialog]
    BB --> CC[🔄 Limpiar carrito automático]
    CC --> DD[🏠 Volver al home]

    style F fill:#c8e6c9
    style BB fill:#c8e6c9
    style P fill:#e3f2fd
```

**📋 Explicación del Flujo del Carrito:**

1. **Persistencia local:** Todos los cambios se guardan automáticamente en SharedPreferences
2. **Cálculos automáticos:** Los totales se recalculan en tiempo real con cada cambio
3. **Feedback inmediato:** Cada acción tiene respuesta visual instantánea
4. **Estado sincronizado:** El badge del menú se actualiza automáticamente
5. **Gestión flexible:** Permite cambiar cantidades, eliminar items o vaciar completamente
6. **Proceso de compra:** Checkout con revisión final antes de confirmar
7. **Limpieza automática:** Después de compra exitosa, el carrito se vacía automáticamente

---

## 📱 Flujo de Responsividad

### Adaptación Automática de Layouts

```mermaid
graph TD
    A[🖥️ App Launch] --> B[📏 Detectar tamaño de pantalla]
    B --> C{📱 ¿Qué dispositivo?}
    
    C -->|📱 < 600px| D[📱 Mobile Layout]
    C -->|📊 600-1200px| E[📊 Tablet Layout]
    C -->|🖥️ > 1200px| F[🖥️ Desktop Layout]
    
    D --> G[📱 Single column grid]
    E --> H[📊 2-3 column grid]
    F --> I[🖥️ 4+ column grid]
    
    G --> J[📱 Navigation Drawer]
    H --> K[📊 Bottom Navigation]
    I --> L[🖥️ Side Navigation]
    
    J --> M[📱 Compact cards]
    K --> N[📊 Medium cards]
    L --> O[🖥️ Large cards]
    
    M --> P[📱 Touch-optimized buttons]
    N --> Q[📊 Mixed interaction]
    O --> R[🖥️ Mouse-optimized buttons]
    
    P --> S[📱 Stacked layout]
    Q --> T[📊 Flexible layout]
    R --> U[🖥️ Multi-panel layout]

    style D fill:#ffecb3
    style E fill:#e1f5fe
    style F fill:#f3e5f5
```

**📋 Explicación de Responsividad:**

1. **Detección automática:** La app detecta el tamaño de pantalla al inicio y en rotaciones
2. **Breakpoints inteligentes:** Usa breakpoints estándar para categorizar dispositivos
3. **Layouts específicos:** Cada tipo de dispositivo tiene un layout optimizado
4. **Navegación adaptada:** El tipo de navegación cambia según el espacio disponible
5. **Componentes flexibles:** Cards, botones y grids se adaptan al contexto
6. **Interacción apropiada:** Optimizado para touch en móviles, mouse en desktop
7. **Performance optimizada:** Solo carga los componentes necesarios para cada layout

---

## 📊 Estados de la Aplicación

### Gestión Global de Estados con BLoC

```mermaid
graph TD
    A[🚀 App Start] --> B[🏭 DependencyInjection]
    B --> C[📦 Provider Setup]
    C --> D[🔧 BLoC Initialization]
    
    D --> E[🔐 AuthBloc]
    D --> F[🛍️ ProductsBloc]
    D --> G[🛒 CartBloc]
    D --> H[🏷️ CategoriesBloc]
    
    E --> I{🔐 Auth States}
    I --> J[❓ AuthUnknown]
    I --> K[⏳ AuthLoading]
    I --> L[✅ AuthAuthenticated]
    I --> M[❌ AuthUnauthenticated]
    
    F --> N{📱 Product States}
    N --> O[⏳ ProductsLoading]
    N --> P[✅ ProductsLoaded]
    N --> Q[❌ ProductsError]
    
    G --> R{🛒 Cart States}
    R --> S[📭 CartEmpty]
    R --> T[📋 CartLoaded]
    R --> U[⏳ CartLoading]
    
    H --> V{🏷️ Category States}
    V --> W[⏳ CategoriesLoading]
    V --> X[✅ CategoriesLoaded]
    V --> Y[❌ CategoriesError]

    style L fill:#c8e6c9
    style P fill:#c8e6c9
    style T fill:#c8e6c9
    style X fill:#c8e6c9
```

**📋 Explicación de Estados:**

1. **Inicialización ordenada:** Los BLoCs se inicializan en orden específico a través de DependencyInjection
2. **Estados reactivos:** Cada BLoC maneja sus propios estados de forma independiente
3. **Comunicación cross-BLoC:** Los BLoCs pueden escucharse entre sí cuando es necesario
4. **Estados predecibles:** Cada estado tiene un propósito claro y transiciones bien definidas
5. **Error handling integrado:** Cada BLoC maneja sus propios errores de forma consistente
6. **Performance optimizada:** Solo se rebuildeban widgets que realmente necesitan actualizarse

---

## 🔄 Evolución Arquitectónica (Octubre 2025)

### Migración de Either a Excepciones Nativas

#### **📋 Comparación de Flujos: Antes vs Después**

**🔴 ANTES (con Either Pattern):**
```mermaid
graph TD
    A[🌐 API Call] --> B[📦 DataSource]
    B --> C[🔄 try/catch]
    C -->|✅ Success| D[📊 Either.right(data)]
    C -->|❌ Error| E[🚫 Either.left(failure)]
    
    D --> F[📦 Repository]
    E --> F
    F --> G[🎯 UseCase]
    G --> H[🔧 BLoC]
    
    H --> I[📊 result.fold()]
    I -->|Left| J[🚨 emit(ErrorState)]
    I -->|Right| K[✅ emit(SuccessState)]
    
    style D fill:#e3f2fd
    style E fill:#ffcdd2
    style I fill:#fff3e0
```

**🟢 DESPUÉS (con Excepciones Nativas):**
```mermaid
graph TD
    A[🌐 API Call] --> B[📦 DataSource] 
    B --> C[🔄 External Either.fold()]
    C -->|✅ Success| D[📊 return data]
    C -->|❌ Error| E[💥 throw AppException]
    
    D --> F[📦 Repository]
    E --> F
    F --> G[🎯 UseCase] 
    G --> H[🔧 BLoC]
    
    H --> I[🔄 try/catch]
    I -->|catch| J[🚨 emit(ErrorState)]
    I -->|success| K[✅ emit(SuccessState)]
    
    style D fill:#c8e6c9
    style E fill:#ffcdd2
    style I fill:#e8f5e8
```

#### **⚡ Beneficios del Nuevo Flujo:**

1. **🎯 Simplicidad de código**: Eliminación de `fold()` y manejo más directo
2. **📚 Familiar para desarrolladores**: `try/catch` es estándar en Dart/Flutter
3. **🔧 Menos dependencias**: Eliminación de `dartz` del proyecto
4. **🚀 Performance**: Menos overhead de wrapping en Either
5. **🏗️ Arquitectura preservada**: Clean Architecture mantenida intacta

#### **🔍 Detalle de la Transformación por Capas:**

**Capa de Datos (DataSource):**
```dart
// ANTES
Future<Either<Failure, List<Product>>> getProducts() async {
  try {
    final products = await api.getProducts();
    return Right(products);
  } catch (e) {
    return Left(NetworkFailure());
  }
}

// DESPUÉS  
Future<List<Product>> getProducts() async {
  final either = await externalPackage.getProducts();
  return either.fold(
    (failure) => throw NetworkException(),
    (products) => products,
  );
}
```

**Capa de Dominio (UseCase):**
```dart
// ANTES
Future<Either<Failure, List<Product>>> call() =>
    repository.getProducts();

// DESPUÉS
Future<List<Product>> call() => 
    repository.getProducts();
```

**Capa de Presentación (BLoC):**
```dart
// ANTES
final result = await useCase();
result.fold(
  (failure) => emit(ProductsError(failure)),
  (products) => emit(ProductsLoaded(products)),
);

// DESPUÉS
try {
  final products = await useCase();
  emit(ProductsLoaded(products));
} catch (e) {
  final exception = e is AppException ? e : UnknownException();
  emit(ProductsError(exception));
}
```

#### **🎨 Nuevos Diagramas de Arquitectura:**

```mermaid
graph TD
    A[📱 UI Layer] --> B[🔧 BLoC Layer]
    B --> C[🎯 UseCase Layer]
    C --> D[📦 Repository Layer]
    D --> E[📊 DataSource Layer]
    E --> F[🌐 External Package]
    
    F -->|Either<Failure,T>| E
    E -->|fold() + throw| D
    D -->|Future<T>| C
    C -->|Future<T>| B
    B -->|try/catch| A
    
    G[🚨 AppException Hierarchy]
    G --> H[NetworkException]
    G --> I[TimeoutException]
    G --> J[ServerException]
    G --> K[ProductNotFoundException]
    
    E -.->|throws| G
    
    style A fill:#e3f2fd
    style B fill:#f3e5f5
    style C fill:#e8f5e8
    style D fill:#fff3e0
    style E fill:#fce4ec
    style F fill:#e0f2f1
    style G fill:#ffebee
```

---

*Documentación actualizada - FASE5 E-commerce App 🛍️*
*Última actualización: Octubre 2025 - Migración a excepciones nativas*
