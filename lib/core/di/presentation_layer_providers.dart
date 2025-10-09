import 'package:provider/single_child_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../presentation/bloc/product/product_bloc.dart';
import '../../presentation/bloc/product/product_event.dart';
import '../../presentation/bloc/auth/auth_bloc.dart';
import '../../presentation/bloc/cart/cart_bloc.dart';
import '../../domain/products/usecases/products_usecases.dart';
import '../../domain/cart/usecases/cart_usecases.dart';
import '../../domain/cart/usecases/get_cart_snapshot.dart';
import '../../presentation/bloc/cart/cart_event.dart';
import '../../domain/auth/services/auth_service.dart';
import '../../presentation/bloc/categories/categories_cubit.dart';

/// Configuración específica de la capa de presentación
/// 
/// Responsabilidad única: Configurar BLoCs y state management
class PresentationLayerProviders {
  
  static List<SingleChildWidget> get providers => [
    // Auth BLoC - Estado de autenticación unificado
    BlocProvider<AuthBloc>(
      create: (context) => AuthBloc(
        authService: context.read<AuthService>(),
      ),
    ),
    // Categories Cubit - categorías reales
    BlocProvider<CategoriesCubit>(
      create: (context) => CategoriesCubit(
        getCategories: context.read<GetCategories>(),
      )..load(),
    ),
    // Product BLoC - Gestión de estado de productos
    BlocProvider<ProductBloc>(
      create: (context) => ProductBloc(
        getProducts: context.read<GetProducts>(),
        getProductDetail: context.read<GetProductDetail>(),
      )..add(const ProductLoadRequested()),
    ),
    
    // Cart BLoC - Gestión de estado del carrito
    BlocProvider<CartBloc>(
      create: (context) => CartBloc(
        watchCartItems: context.read<WatchCartItems>(),
        addToCart: context.read<AddToCart>(),
        changeCartQuantity: context.read<ChangeCartQuantity>(),
        clearCart: context.read<ClearCart>(),
        getCartSnapshot: context.read<GetCartSnapshot>(),
      )..add(const CartLoadRequested()),
    ),
  ];
}