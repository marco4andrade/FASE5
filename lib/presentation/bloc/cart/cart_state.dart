import 'package:equatable/equatable.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';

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
  final List<CartProductModel> items;

  const CartLoading({this.items = const []});

  @override
  List<Object?> get props => [items];
}

/// Estado cuando el carrito está cargado correctamente
class CartLoaded extends CartState {
  final List<CartProductModel> items;

  const CartLoaded({required this.items});

  @override
  List<Object?> get props => [items];

  /// Getter para obtener el total de items
  int get totalItems => items.fold(0, (total, item) => total + item.quantity);

  /// Getter para verificar si el carrito está vacío
  bool get isEmpty => items.isEmpty;
}