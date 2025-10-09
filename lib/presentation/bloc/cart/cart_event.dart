import 'package:equatable/equatable.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

/// Evento para cargar los items del carrito
class CartLoadRequested extends CartEvent {
  const CartLoadRequested();
}

/// Evento para agregar un producto al carrito
class CartItemAddRequested extends CartEvent {
  final int productId;
  final int quantity;

  const CartItemAddRequested({
    required this.productId,
    this.quantity = 1,
  });

  @override
  List<Object?> get props => [productId, quantity];
}

/// Evento para cambiar la cantidad de un item en el carrito
class CartItemQuantityChangeRequested extends CartEvent {
  final int productId;
  final int newQuantity;

  const CartItemQuantityChangeRequested({
    required this.productId,
    required this.newQuantity,
  });

  @override
  List<Object?> get props => [productId, newQuantity];
}

/// Evento para limpiar el carrito
class CartClearRequested extends CartEvent {
  const CartClearRequested();
}