import 'package:equatable/equatable.dart';
import 'package:fase5/domain/cart/entities/cart_item_entity.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

/// Estado inicial del carrito
class CartInitial extends CartState {
  const CartInitial();
}

/// Estado de carga del carrito
class CartLoading extends CartState {
  final List<CartItemEntity> items;

  const CartLoading({this.items = const []});

  @override
  List<Object?> get props => [items];
}

/// Estado cuando el carrito está cargado correctamente
class CartLoaded extends CartState {
  final List<CartItemEntity> items;

  const CartLoaded({required this.items});

  @override
  List<Object?> get props => [items];

  /// Getter para obtener el total de items
  int get totalItems => items.fold(0, (total, item) => total + item.quantity);

  /// Getter para verificar si el carrito está vacío
  bool get isEmpty => items.isEmpty;
}

/// Estado de error del carrito
class CartError extends CartState {
  final String message;
  final List<CartItemEntity> items;

  const CartError({
    required this.message,
    this.items = const [],
  });

  @override
  List<Object?> get props => [message, items];
}