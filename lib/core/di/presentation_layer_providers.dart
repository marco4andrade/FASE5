import 'package:provider/single_child_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../presentation/bloc/product/product_bloc.dart';
import '../../presentation/bloc/product/product_event.dart';
import '../../presentation/bloc/auth/auth_bloc.dart';
import '../../presentation/bloc/auth/auth_event.dart';
import '../../presentation/bloc/cart/cart_bloc.dart';
import '../../presentation/bloc/cart/cart_event.dart';
import '../../presentation/bloc/categories/categories_bloc.dart';
import '../../presentation/bloc/categories/categories_event.dart';

/// Configuración simplificada de la capa de presentación
/// 
/// Responsabilidad única: Configurar BLoCs con dependencias internas
class PresentationLayerProviders {
  
  static List<SingleChildWidget> get providers => [
    // Auth BLoC - Estado de autenticación con dependencias internas
    BlocProvider<AuthBloc>(
      create: (context) => AuthBloc()..add(const AuthAppStarted()),
    ),
    // Categories Bloc - categorías con dependencias internas
    BlocProvider<CategoriesBloc>(
      create: (context) => CategoriesBloc()..add(const CategoriesLoadRequested()),
    ),
    // Product BLoC - Gestión de estado de productos con dependencias internas
    BlocProvider<ProductBloc>(
      create: (context) => ProductBloc()..add(const ProductLoadRequested()),
    ),
    
    // Cart BLoC - Gestión del carrito con dependencias internas
    BlocProvider<CartBloc>(
      create: (context) => CartBloc()..add(const CartLoadRequested()),
    ),
  ];
}