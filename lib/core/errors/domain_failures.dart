import 'package:equatable/equatable.dart';

/// Base class para todos los errores del dominio
/// 
/// Proporciona una jerarquía tipada de errores que permite
/// manejo específico sin depender de strings o excepciones genéricas.
sealed class DomainFailure extends Equatable {
  final String message;
  final String? code;
  
  const DomainFailure({
    required this.message,
    this.code,
  });
  
  @override
  List<Object?> get props => [message, code];
  
  @override
  String toString() => 'DomainFailure(message: $message, code: $code)';
}

/// Errores relacionados con conectividad y red
final class NetworkFailure extends DomainFailure {
  const NetworkFailure({
    super.message = 'Error de conexión',
    super.code = 'NETWORK_ERROR',
  });
}

final class TimeoutFailure extends DomainFailure {
  const TimeoutFailure({
    super.message = 'Tiempo de espera agotado',
    super.code = 'TIMEOUT_ERROR',
  });
}

/// Errores relacionados con servidor/API
final class ServerFailure extends DomainFailure {
  final int? statusCode;
  
  const ServerFailure({
    super.message = 'Error del servidor',
    super.code = 'SERVER_ERROR',
    this.statusCode,
  });
  
  @override
  List<Object?> get props => [...super.props, statusCode];
}

final class UnauthorizedFailure extends DomainFailure {
  const UnauthorizedFailure({
    super.message = 'No autorizado',
    super.code = 'UNAUTHORIZED',
  });
}

final class ForbiddenFailure extends DomainFailure {
  const ForbiddenFailure({
    super.message = 'Acceso prohibido',
    super.code = 'FORBIDDEN',
  });
}

/// Errores relacionados con recursos no encontrados
final class NotFoundFailure extends DomainFailure {
  final String? resourceType;
  final String? resourceId;
  
  const NotFoundFailure({
    super.message = 'Recurso no encontrado',
    super.code = 'NOT_FOUND',
    this.resourceType,
    this.resourceId,
  });
  
  @override
  List<Object?> get props => [...super.props, resourceType, resourceId];
}

/// Errores relacionados con cache/almacenamiento local
final class CacheFailure extends DomainFailure {
  const CacheFailure({
    super.message = 'Error de cache',
    super.code = 'CACHE_ERROR',
  });
}

final class StorageFailure extends DomainFailure {
  const StorageFailure({
    super.message = 'Error de almacenamiento',
    super.code = 'STORAGE_ERROR',
  });
}

/// Errores relacionados con validación y datos
final class ValidationFailure extends DomainFailure {
  final String? field;
  
  const ValidationFailure({
    super.message = 'Error de validación',
    super.code = 'VALIDATION_ERROR',
    this.field,
  });
  
  @override
  List<Object?> get props => [...super.props, field];
}

final class ParseFailure extends DomainFailure {
  const ParseFailure({
    super.message = 'Error al procesar datos',
    super.code = 'PARSE_ERROR',
  });
}

/// Errores específicos del dominio de productos
final class ProductNotFoundFailure extends NotFoundFailure {
  const ProductNotFoundFailure({
    String? productId,
  }) : super(
    message: 'Producto no encontrado',
    code: 'PRODUCT_NOT_FOUND',
    resourceType: 'Product',
    resourceId: productId,
  );
}

final class CategoriesLoadFailure extends DomainFailure {
  const CategoriesLoadFailure({
    super.message = 'Error al cargar categorías',
    super.code = 'CATEGORIES_LOAD_ERROR',
  });
}

/// Errores específicos del dominio de autenticación
final class InvalidCredentialsFailure extends DomainFailure {
  const InvalidCredentialsFailure({
    super.message = 'Credenciales inválidas',
    super.code = 'INVALID_CREDENTIALS',
  });
}

final class TokenExpiredFailure extends DomainFailure {
  const TokenExpiredFailure({
    super.message = 'Sesión expirada',
    super.code = 'TOKEN_EXPIRED',
  });
}

final class UserRegistrationFailure extends DomainFailure {
  const UserRegistrationFailure({
    super.message = 'Error al registrar usuario',
    super.code = 'USER_REGISTRATION_ERROR',
  });
}

/// Errores específicos del dominio de carrito
final class CartOperationFailure extends DomainFailure {
  const CartOperationFailure({
    super.message = 'Error en operación del carrito',
    super.code = 'CART_OPERATION_ERROR',
  });
}

final class InsufficientStockFailure extends DomainFailure {
  final int availableStock;
  final int requestedQuantity;
  
  const InsufficientStockFailure({
    required this.availableStock,
    required this.requestedQuantity,
    super.message = 'Stock insuficiente',
    super.code = 'INSUFFICIENT_STOCK',
  });
  
  @override
  List<Object?> get props => [...super.props, availableStock, requestedQuantity];
}

/// Error genérico para casos no previstos
final class UnknownFailure extends DomainFailure {
  final Object? originalError;
  
  const UnknownFailure({
    super.message = 'Error desconocido',
    super.code = 'UNKNOWN_ERROR',
    this.originalError,
  });
  
  @override
  List<Object?> get props => [...super.props, originalError];
}