import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../../data/products/repositories/product_repository_cache.dart';
import '../../data/products/repositories/product_repository_impl.dart';
import '../../domain/products/repositories/product_repository.dart';
import '../../domain/products/usecases/products_usecases.dart';
import '../../domain/cart/repositories/cart_repository.dart';
import '../../domain/cart/usecases/cart_usecases.dart';
import '../../domain/cart/usecases/get_cart_snapshot.dart';

/// Configuración específica de la capa de dominio
/// 
/// Responsabilidad única: Configurar abstracciones y use cases
class DomainLayerProviders {
  
  static List<SingleChildWidget> get providers => [
    // Repository abstractions
    Provider<ProductRepository>(
      create: (context) => CachedProductRepository(
        context.read<ProductRepositoryImpl>(),
      ),
    ),
    
    // Product use cases
    Provider<GetProducts>(
      create: (context) => GetProducts(
        context.read<ProductRepository>(),
      ),
    ),
    
    Provider<GetProductDetail>(
      create: (context) => GetProductDetail(
        context.read<ProductRepository>(),
      ),
    ),

    Provider<GetCategories>(
      create: (context) => GetCategories(
        context.read<ProductRepository>(),
      ),
    ),
    
    // Cart use cases
    Provider<WatchCartItems>(
      create: (context) => WatchCartItems(
        context.read<CartRepository>(),
      ),
    ),
    
    Provider<AddToCart>(
      create: (context) => AddToCart(
        context.read<CartRepository>(),
      ),
    ),
    
    Provider<ChangeCartQuantity>(
      create: (context) => ChangeCartQuantity(
        context.read<CartRepository>(),
      ),
    ),
    
    Provider<ClearCart>(
      create: (context) => ClearCart(
        context.read<CartRepository>(),
      ),
    ),

    Provider<GetCartSnapshot>(
      create: (context) => GetCartSnapshot(
        context.read<CartRepository>(),
      ),
    ),
  ];
}