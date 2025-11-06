import 'package:equatable/equatable.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';
import '../../../core/exceptions/app_exceptions.dart';

/// Estados para el ProductBloc
/// 
/// Define todos los estados posibles de los productos siguiendo
/// el patrón BLoC con inmutabilidad y comparación por valor.
abstract class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object?> get props => [];
}

/// Estado inicial - no se han cargado productos aún
class ProductInitial extends ProductState {
  const ProductInitial();
}

/// Estado de carga - productos siendo cargados
class ProductLoading extends ProductState {
  const ProductLoading();
}

/// Estado de éxito - productos cargados correctamente
class ProductLoaded extends ProductState {
  final List<ProductModel> products;
  final bool hasLoaded;

  const ProductLoaded({
    required this.products,
    this.hasLoaded = true,
  });

  @override
  List<Object?> get props => [products, hasLoaded];

  /// Método para obtener un producto por ID
  ProductModel? getProductById(int id) {
    try {
      return products.firstWhere((product) => product.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Método para crear una copia con nuevos productos
  ProductLoaded copyWith({
    List<ProductModel>? products,
    bool? hasLoaded,
  }) {
    return ProductLoaded(
      products: products ?? this.products,
      hasLoaded: hasLoaded ?? this.hasLoaded,
    );
  }
}

/// Estado de error - falló la carga de productos con error tipado
class ProductError extends ProductState {
  final AppException failure;
  final List<ProductModel> products; // Productos previos (si los hay)

  const ProductError({
    required this.failure,
    this.products = const [],
  });

  @override
  List<Object?> get props => [failure, products];

  /// Mensaje legible para el usuario
  String get userMessage {
    return switch (failure) {
      NetworkException() => 'Problemas de conexión. Verifica tu internet.',
      TimeoutException() => 'La operación tardó demasiado. Intenta de nuevo.',
      ServerException() => 'Error del servidor. Intenta más tarde.',
      ProductNotFoundException() => 'Producto no encontrado.',
      CategoriesLoadException() => 'Error al cargar categorías.',
      _ => 'Error inesperado. ${failure.message}',
    };
  }

  /// Getter de conveniencia para compatibilidad
  String get message => userMessage;
}
