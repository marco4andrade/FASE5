/// Excepciones personalizadas para el dominio de la aplicación
/// 
/// Reemplazan DomainFailure eliminando dependencia de dartz
/// Usa el patrón estándar de excepciones en Dart

/// Base para todas las excepciones del dominio
abstract class AppException implements Exception {
  final String message;
  final String? code;
  
  const AppException({
    required this.message,
    this.code,
  });
  
  @override
  String toString() => 'AppException(message: $message, code: $code)';
  
  /// Mapea cualquier excepción a AppException
  /// Útil para manejar errores de APIs externas o errores inesperados
  static AppException mapException(Object error, {String? context}) {
    if (error is AppException) {
      return error;
    }
    
    // Mapeo específico para errores comunes
    final errorMessage = error.toString().toLowerCase();
    
    if (errorMessage.contains('network') || errorMessage.contains('connection')) {
      return NetworkException(
        message: context != null ? '$context: Error de conexión' : 'Error de conexión',
      );
    }
    
    if (errorMessage.contains('timeout') || errorMessage.contains('time out')) {
      return TimeoutException(
        message: context != null ? '$context: Tiempo de espera agotado' : 'Tiempo de espera agotado',
      );
    }
    
    if (errorMessage.contains('unauthorized') || errorMessage.contains('401')) {
      return const UnauthorizedException();
    }
    
    if (errorMessage.contains('forbidden') || errorMessage.contains('403')) {
      return const ForbiddenException();
    }
    
    if (errorMessage.contains('not found') || errorMessage.contains('404')) {
      return NotFoundException(
        message: context != null ? '$context: Recurso no encontrado' : 'Recurso no encontrado',
      );
    }
    
    if (errorMessage.contains('server') || errorMessage.contains('500')) {
      return ServerException(
        message: context != null ? '$context: Error del servidor' : 'Error del servidor',
      );
    }
    
    // Para errores no reconocidos, usar UnknownException
    return UnknownException(
      message: context != null 
        ? '$context: Error inesperado - ${error.toString()}' 
        : 'Error inesperado: ${error.toString()}',
      originalError: error,
    );
  }
}

/// Errores relacionados con conectividad y red
class NetworkException extends AppException {
  const NetworkException({
    super.message = 'Error de conexión',
    super.code = 'NETWORK_ERROR',
  });
}

class TimeoutException extends AppException {
  const TimeoutException({
    super.message = 'Tiempo de espera agotado',
    super.code = 'TIMEOUT_ERROR',
  });
}

/// Errores relacionados con servidor/API
class ServerException extends AppException {
  final int? statusCode;
  
  const ServerException({
    super.message = 'Error del servidor',
    super.code = 'SERVER_ERROR',
    this.statusCode,
  });
}

class UnauthorizedException extends AppException {
  const UnauthorizedException({
    super.message = 'No autorizado',
    super.code = 'UNAUTHORIZED',
  });
}

class ForbiddenException extends AppException {
  const ForbiddenException({
    super.message = 'Acceso prohibido',
    super.code = 'FORBIDDEN',
  });
}

/// Errores relacionados con recursos no encontrados
class NotFoundException extends AppException {
  final String? resourceType;
  final String? resourceId;
  
  const NotFoundException({
    super.message = 'Recurso no encontrado',
    super.code = 'NOT_FOUND',
    this.resourceType,
    this.resourceId,
  });
}

/// Errores relacionados con cache/almacenamiento local
class CacheException extends AppException {
  const CacheException({
    super.message = 'Error de cache',
    super.code = 'CACHE_ERROR',
  });
}

class StorageException extends AppException {
  const StorageException({
    super.message = 'Error de almacenamiento',
    super.code = 'STORAGE_ERROR',
  });
}

/// Errores relacionados con validación y datos
class ValidationException extends AppException {
  final String? field;
  
  const ValidationException({
    super.message = 'Error de validación',
    super.code = 'VALIDATION_ERROR',
    this.field,
  });
}

class ParseException extends AppException {
  const ParseException({
    super.message = 'Error al procesar datos',
    super.code = 'PARSE_ERROR',
  });
}

/// Errores específicos del dominio de productos
class ProductNotFoundException extends NotFoundException {
  const ProductNotFoundException({
    String? productId,
  }) : super(
    message: 'Producto no encontrado',
    code: 'PRODUCT_NOT_FOUND',
    resourceType: 'Product',
    resourceId: productId,
  );
}

class CategoriesLoadException extends AppException {
  const CategoriesLoadException({
    super.message = 'Error al cargar categorías',
    super.code = 'CATEGORIES_LOAD_ERROR',
  });
}

/// Errores específicos del dominio de autenticación
class InvalidCredentialsException extends AppException {
  const InvalidCredentialsException({
    super.message = 'Credenciales inválidas',
    super.code = 'INVALID_CREDENTIALS',
  });
}

class TokenExpiredException extends AppException {
  const TokenExpiredException({
    super.message = 'Sesión expirada',
    super.code = 'TOKEN_EXPIRED',
  });
}

class UserRegistrationException extends AppException {
  const UserRegistrationException({
    super.message = 'Error al registrar usuario',
    super.code = 'USER_REGISTRATION_ERROR',
  });
}

/// Errores específicos del dominio de carrito
class CartOperationException extends AppException {
  const CartOperationException({
    super.message = 'Error en operación del carrito',
    super.code = 'CART_OPERATION_ERROR',
  });
}

class InsufficientStockException extends AppException {
  final int availableStock;
  final int requestedQuantity;
  
  const InsufficientStockException({
    required this.availableStock,
    required this.requestedQuantity,
    super.message = 'Stock insuficiente',
    super.code = 'INSUFFICIENT_STOCK',
  });
}

/// Error genérico para casos no previstos
class UnknownException extends AppException {
  final Object? originalError;
  
  const UnknownException({
    super.message = 'Error desconocido',
    super.code = 'UNKNOWN_ERROR',
    this.originalError,
  });
}