import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fase5/domain/products/usecases/products_usecases.dart';
import 'package:fase5/domain/products/entities/product_entity.dart';
import 'package:fase5/core/exceptions/app_exceptions.dart';
import 'product_event.dart';
import 'product_state.dart';

/// BLoC para manejo de productos
/// 
/// Maneja la lógica de negocio de productos siguiendo el patrón BLoC.
/// Responsabilidades: cargar productos, refresh, obtener por ID.
class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetProducts _getProducts;
  final GetProductDetail _getProductDetail;

  ProductBloc({
    required GetProducts getProducts,
    required GetProductDetail getProductDetail,
  })  : _getProducts = getProducts,
        _getProductDetail = getProductDetail,
        super(const ProductInitial()) {
    
    // Registrar handlers para cada evento
    on<ProductLoadRequested>(_onLoadRequested);
    on<ProductRefreshRequested>(_onRefreshRequested);
    on<ProductByIdRequested>(_onByIdRequested);
  }

  /// Handler para carga inicial de productos
  Future<void> _onLoadRequested(
    ProductLoadRequested event,
    Emitter<ProductState> emit,
  ) async {
    // Solo cargar si no hemos cargado antes o si estamos en error
    final currentState = state;
    if (currentState is ProductLoaded && currentState.hasLoaded) {
      return; // Ya tenemos productos cargados
    }

    emit(const ProductLoading());
    
    try {
      final products = await _getProducts();
      emit(ProductLoaded(products: products));
    } catch (e) {
      final exception = e is AppException ? e : UnknownException(
        message: 'Error inesperado al cargar productos: ${e.toString()}',
        originalError: e,
      );
      emit(ProductError(failure: exception));
    }
  }

  /// Handler para refresh (forzar recarga)
  Future<void> _onRefreshRequested(
    ProductRefreshRequested event,
    Emitter<ProductState> emit,
  ) async {
    // Mantener productos actuales mientras cargamos
    final currentProducts = switch (state) {
      ProductLoaded(products: final products) => products,
      ProductError(products: final products) => products,
      _ => <ProductEntity>[],
    };

    // Mostrar loading solo si no hay productos previos
    if (currentProducts.isEmpty) {
      emit(const ProductLoading());
    }

    try {
      final products = await _getProducts();
      emit(ProductLoaded(products: products));
    } catch (e) {
      final exception = e is AppException ? e : UnknownException(
        message: 'Error inesperado al refrescar productos: ${e.toString()}',
        originalError: e,
      );
      emit(ProductError(
        failure: exception,
        products: currentProducts,
      ));
    }
  }

  /// Handler para obtener producto por ID
  Future<void> _onByIdRequested(
    ProductByIdRequested event,
    Emitter<ProductState> emit,
  ) async {
    // Si ya tenemos productos cargados, buscar en la lista
    if (state is ProductLoaded) {
      final currentState = state as ProductLoaded;
      final product = currentState.getProductById(event.productId);
      if (product != null) {
        return; // Producto ya disponible, no hacer nada
      }
    }

    // Si no tenemos el producto, cargarlo individualmente
    try {
      final product = await _getProductDetail(event.productId);
      
      if (state is ProductLoaded) {
        final currentState = state as ProductLoaded;
        final updatedProducts = [...currentState.products];
        
        // Reemplazar si existe, agregar si no existe
        final existingIndex = updatedProducts.indexWhere((p) => p.id == product.id);
        if (existingIndex >= 0) {
          updatedProducts[existingIndex] = product;
        } else {
          updatedProducts.add(product);
        }
        
        emit(currentState.copyWith(products: updatedProducts));
      } else {
        // Si no tenemos productos cargados, cargar la lista completa
        add(const ProductLoadRequested());
      }
    } catch (e) {
      // No emitir error por un producto individual, mantener estado actual
      // Opcionalmente podrías mostrar un snackbar o logging aquí
      print('Error al cargar producto ${event.productId}: $e');
    }
  }
}