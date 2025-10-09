import 'package:equatable/equatable.dart';
import '../../../core/errors/domain_failures.dart';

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
  final DomainFailure failure;
  const CategoriesError(this.failure);
  
  @override
  List<Object?> get props => [failure];
  
  /// Mensaje legible para el usuario
  String get userMessage {
    return switch (failure) {
      NetworkFailure() => 'Problemas de conexión al cargar categorías.',
      CategoriesLoadFailure() => failure.message,
      _ => 'Error al cargar categorías: ${failure.message}',
    };
  }
  
  /// Getter de conveniencia para compatibilidad
  String get message => userMessage;
}
