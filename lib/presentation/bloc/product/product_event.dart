import 'package:equatable/equatable.dart';

/// Eventos para el ProductBloc
/// 
/// Define todos los eventos posibles que pueden disparar cambios
/// en el estado de productos siguiendo el patrón BLoC.
abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

/// Evento para cargar productos inicialmente
class ProductLoadRequested extends ProductEvent {
  const ProductLoadRequested();
}

/// Evento para refrescar productos (forzar recarga)
class ProductRefreshRequested extends ProductEvent {
  const ProductRefreshRequested();
}

/// Evento para obtener un producto específico por ID
class ProductByIdRequested extends ProductEvent {
  final int productId;

  const ProductByIdRequested(this.productId);

  @override
  List<Object?> get props => [productId];
}