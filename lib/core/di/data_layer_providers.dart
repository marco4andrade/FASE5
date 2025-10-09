import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart' as fs;
import '../../domain/auth/services/auth_service.dart';
import '../../domain/auth/repositories/auth_repository.dart';
import '../../data/auth/repositories/auth_repository_impl.dart';
import '../../data/auth/auth_token_storage.dart';
import '../../data/products/datasources/product_remote_datasource.dart';
import '../../data/products/repositories/product_repository_impl.dart';
import '../../data/cart/repositories/persistent_cart_repository.dart';
import '../../domain/cart/repositories/cart_repository.dart';

/// Configuración específica de la capa de datos
/// 
/// Responsabilidad única: Configurar data sources y repository implementations
class DataLayerProviders {
  
  static List<SingleChildWidget> get providers => [
    // External API adapter
    Provider<fs.ProductRepositoryImpl>(
      create: (_) => fs.ProductRepositoryImpl(),
    ),
    // User repository externo para login
    Provider<fs.UserRepositoryImpl>(
      create: (_) => fs.UserRepositoryImpl(),
    ),
    // AuthRepository (adaptador dominio)
    Provider<AuthRepository>(
      create: (ctx) => AuthRepositoryImpl(userRepo: ctx.read<fs.UserRepositoryImpl>()),
    ),
    // Token storage
    Provider<AuthTokenStorage>(
      create: (_) => AuthTokenStorage(),
    ),
    // Auth service
    Provider<AuthService>(
      create: (ctx) => AuthService(
        userRepo: ctx.read<AuthRepository>(),
        storage: ctx.read<AuthTokenStorage>(),
      ),
    ),
    
    // Data sources
    Provider<ProductRemoteDataSource>(
      create: (context) => ProductRemoteDataSource(
        repository: context.read<fs.ProductRepositoryImpl>(),
      ),
    ),
    
    // Repository implementations
    Provider<ProductRepositoryImpl>(
      create: (context) => ProductRepositoryImpl(
        local: context.read<ProductRemoteDataSource>(),
      ),
    ),
    
    Provider<CartRepository>(
      create: (_) => PersistentCartRepository(),
    ),
  ];
}