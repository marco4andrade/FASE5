import 'dart:async';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fase5/domain/cart/entities/cart_item_entity.dart';
import 'package:fase5/domain/cart/repositories/cart_repository.dart';

/// Repositorio de carrito persistente usando SharedPreferences.
/// Clave: 'cart_items_v1'
class PersistentCartRepository implements CartRepository {
  static const _key = 'cart_items_v1';
  final List<CartItemEntity> _items = [];
  final _controller = StreamController<List<CartItemEntity>>.broadcast();
  bool _loaded = false;
  bool _disposed = false;

  Future<void> _loadIfNeeded() async {
    if (_loaded) return;
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw != null) {
      try {
        final list = (jsonDecode(raw) as List).cast<Map<String,dynamic>>();
        _items
          ..clear()
          ..addAll(list.map((m) => CartItemEntity(productId: m['id'] as int, quantity: m['q'] as int)));
      } catch (_) {
        // Ignorar corrupción.
      }
    }
    _loaded = true;
    _emit();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    final data = _items.map((e) => {'id': e.productId, 'q': e.quantity}).toList();
    await prefs.setString(_key, jsonEncode(data));
  }

  void _emit() {
    if (!_disposed && !_controller.isClosed) {
      _controller.add(List.unmodifiable(_items));
    }
  }

  @override
  Future<void> add(int productId, {int quantity = 1}) async {
    await _loadIfNeeded();
    final index = _items.indexWhere((e) => e.productId == productId);
    if (index >= 0) {
      final current = _items[index];
      _items[index] = current.copyWith(quantity: current.quantity + quantity);
    } else {
      _items.add(CartItemEntity(productId: productId, quantity: quantity));
    }
    _emit();
    await _persist();
  }

  @override
  Future<void> changeQuantity(int productId, int quantity) async {
    await _loadIfNeeded();
    final index = _items.indexWhere((e) => e.productId == productId);
    if (index >= 0) {
      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index] = _items[index].copyWith(quantity: quantity);
      }
      _emit();
      await _persist();
    }
  }

  @override
  Future<void> clear() async {
    await _loadIfNeeded();
    _items.clear();
    _emit();
    await _persist();
  }

  @override
  List<CartItemEntity> getItems() => List.unmodifiable(_items);

  @override
  Future<void> remove(int productId) async {
    await _loadIfNeeded();
    _items.removeWhere((e) => e.productId == productId);
    _emit();
    await _persist();
  }

  @override
  Stream<List<CartItemEntity>> watchItems() async* {
    // Garantiza carga inicial antes de emitir
    await _loadIfNeeded();
    // Primera emisión inmediata (snapshot actual)
    yield List.unmodifiable(_items);
    // Luego propagamos el stream interno
    yield* _controller.stream;
  }

  void dispose() {
    _disposed = true;
    _controller.close();
  }
}
