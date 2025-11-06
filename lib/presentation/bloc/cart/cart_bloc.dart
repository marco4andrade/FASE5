import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/cart/usecases/cart_usecases.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartUsecases _cartUsecases;
  
  CartBloc() : _cartUsecases = CartUsecases(), super(const CartInitial()) {
    on<CartLoadRequested>(_onLoadRequested);
    on<CartItemAddRequested>(_onAddToCart);
    on<CartItemQuantityChangeRequested>(_onChangeQuantity);
    on<CartClearRequested>(_onClearCart);
  }

  Future<void> _onLoadRequested(
    CartLoadRequested event,
    Emitter<CartState> emit,
  ) async {
    emit(const CartLoading());
    
    // Obtener items del carrito desde los casos de uso
    final items = _cartUsecases.getCartItems();
    emit(CartLoaded(items: items));
  }

  Future<void> _onAddToCart(
    CartItemAddRequested event,
    Emitter<CartState> emit,
  ) async {
    final currentItems = _cartUsecases.getCartItems();
    emit(CartLoading(items: currentItems));
    
    await _cartUsecases.addToCart(event.productId, quantity: event.quantity);
    
    final updatedItems = _cartUsecases.getCartItems();
    emit(CartLoaded(items: updatedItems));
  }

  Future<void> _onChangeQuantity(
    CartItemQuantityChangeRequested event,
    Emitter<CartState> emit,
  ) async {
    final currentItems = _cartUsecases.getCartItems();
    emit(CartLoading(items: currentItems));
    
    await _cartUsecases.changeQuantity(event.productId, event.newQuantity);
    
    final updatedItems = _cartUsecases.getCartItems();
    emit(CartLoaded(items: updatedItems));
  }

  Future<void> _onClearCart(
    CartClearRequested event,
    Emitter<CartState> emit,
  ) async {
    final currentItems = _cartUsecases.getCartItems();
    emit(CartLoading(items: currentItems));
    
    await _cartUsecases.clearCart();
    
    emit(const CartLoaded(items: []));
  }
}