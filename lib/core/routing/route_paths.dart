/// Centraliza las rutas nombradas de la app.
class RoutePaths {
  static const root = '/';
  static const home = '/home';
  static const login = '/login';
  static const products = '/products';
  static String product(int id) => '/products/$id';
  static const cartSingle = '/cart';
  static const settings = '/settings';
  static const search = '/search';
  static const support = '/support';
}
