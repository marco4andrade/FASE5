import 'dart:async'; // Aún usado para Future signatures
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fase5/domain/cart/usecases/cart_usecases.dart';
import 'package:fase5/domain/cart/usecases/get_cart_snapshot.dart';
import 'package:fase5/domain/cart/entities/cart_item_entity.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final WatchCartItems _watchCartItems;
  final AddToCart _addToCart;
  final ChangeCartQuantity _changeCartQuantity;
  final ClearCart _clearCart;
  final GetCartSnapshot _getCartSnapshot;
  
  CartBloc({
    required WatchCartItems watchCartItems,
    required AddToCart addToCart,
    required ChangeCartQuantity changeCartQuantity,
    required ClearCart clearCart,
    required GetCartSnapshot getCartSnapshot,
  })  : _watchCartItems = watchCartItems,
        _addToCart = addToCart,
        _changeCartQuantity = changeCartQuantity,
        _clearCart = clearCart,
        _getCartSnapshot = getCartSnapshot,
        super(const CartInitial()) {
    on<CartLoadRequested>(_onLoadRequested);
    on<CartItemAddRequested>(_onItemAddRequested);
    on<CartItemQuantityChangeRequested>(_onItemQuantityChangeRequested);
    on<CartClearRequested>(_onClearRequested);
  }

  Future<void> _onLoadRequested(
    CartLoadRequested event,
    Emitter<CartState> emit,
  ) async {
    try {
      // Snapshot inmediato si ya hay datos; si no, mostramos loading
      final snapshot = _getCartSnapshot();
      if (snapshot.isEmpty) {
        emit(const CartLoading());
      } else {
        emit(CartLoaded(items: snapshot));
      }

      // Escucha continua del stream usando la API segura emit.forEach
      await emit.forEach<List<CartItemEntity>>(
        _watchCartItems(),
        onData: (items) {
          return CartLoaded(items: items);
        },
        onError: (error, stackTrace) => CartError(
          message: 'Error cargando el carrito: $error',
          items: state is CartLoaded ? (state as CartLoaded).items : const [],
        ),
      );
    } catch (e) {
      emit(CartError(
        message: 'Error inicializando el carrito: $e',
        items: state is CartLoaded ? (state as CartLoaded).items : [],
      ));
    }
  }

  Future<void> _onItemAddRequested(
    CartItemAddRequested event,
    Emitter<CartState> emit,
  ) async {
    try {
      // Agregar item al carrito (stream emitirá nuevo estado)
      await _addToCart(event.productId, quantity: event.quantity);
      
      // El stream subscription se encargará de emitir el nuevo estado
    } catch (e) {
      emit(CartError(
        message: 'Error agregando producto al carrito: $e',
        items: state is CartLoading ? (state as CartLoading).items : [],
      ));
    }
  }

  Future<void> _onItemQuantityChangeRequested(
    CartItemQuantityChangeRequested event,
    Emitter<CartState> emit,
  ) async {
    try {
      // Cambiar cantidad del item (stream emitirá)
      await _changeCartQuantity(event.productId, event.newQuantity);
      
      // El stream subscription se encargará de emitir el nuevo estado
    } catch (e) {
      emit(CartError(
        message: 'Error cambiando cantidad del producto: $e',
        items: state is CartLoading ? (state as CartLoading).items : [],
      ));
    }
  }

  Future<void> _onClearRequested(
    CartClearRequested event,
    Emitter<CartState> emit,
  ) async {
    try {
      // Limpiar carrito (stream emitirá estado vacío)
      await _clearCart();
      
      // El stream subscription se encargará de emitir el nuevo estado vacío
    } catch (e) {
      emit(CartError(
        message: 'Error limpiando el carrito: $e',
        items: state is CartLoading ? (state as CartLoading).items : [],
      ));
    }
  }
}