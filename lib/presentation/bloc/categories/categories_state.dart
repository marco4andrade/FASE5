import 'package:equatable/equatable.dart';
import '../../../core/exceptions/app_exceptions.dart';

abstract class CategoriesState extends Equatable {
  const CategoriesState();
  @override
  List<Object?> get props => [];
}

class CategoriesInitial extends CategoriesState {
  const CategoriesInitial();
}

class CategoriesLoading extends CategoriesState {
  const CategoriesLoading();
}

class CategoriesLoaded extends CategoriesState {
  final List<String> categories;
  const CategoriesLoaded(this.categories);
  @override
  List<Object?> get props => [categories];
}

class CategoriesError extends CategoriesState {
  final AppException failure;
  const CategoriesError(this.failure);
  
  @override
  List<Object?> get props => [failure];
  
  /// Mensaje legible para el usuario
  String get userMessage {
    return switch (failure) {
      NetworkException() => 'Problemas de conexión al cargar categorías.',
      CategoriesLoadException() => failure.message,
      _ => 'Error al cargar categorías: ${failure.message}',
    };
  }
  
  /// Getter de conveniencia para compatibilidad
  String get message => userMessage;
}
