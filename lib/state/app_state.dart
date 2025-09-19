import 'package:flutter/material.dart';
import '../data/models/book.dart';
import '../data/demo_books.dart';

class AppState extends ChangeNotifier {
  // ===== THEME =====
  bool _isDark = false;
  bool get isDark => _isDark;
  void toggleTheme(bool v) {
    _isDark = v;
    notifyListeners();
  }

  // ===== WISHLIST =====
  final Set<String> _wishlist = {};
  bool isWished(String id) => _wishlist.contains(id);
  void toggleWish(String id) {
    if (_wishlist.contains(id)) {
      _wishlist.remove(id);
    } else {
      _wishlist.add(id);
    }
    notifyListeners();
  }

  // ===== CART (id -> qty) =====
  final Map<String, int> _cart = {};
  Map<String, int> get cart => _cart;

  void addToCart(Book b, {int qty = 1}) {
    _cart.update(b.id, (v) => v + qty, ifAbsent: () => qty);
    notifyListeners();
  }

  void removeFromCart(String id) {
    _cart.remove(id);
    notifyListeners();
  }

  void changeQty(String id, int qty) {
    if (qty <= 0) {
      _cart.remove(id);
    } else {
      _cart[id] = qty;
    }
    notifyListeners();
  }

  // ===== ORDERS (đơn giản, in-memory) =====
  final List<_Order> _orders = [];
  List<_Order> get orders => _orders;

  // ===== NOTIFICATIONS =====
  final List<String> _notifications = [];
  List<String> get notifications => _notifications;

  int cartTotalVnd(Map<String, Book> byId) {
    int sum = 0;
    _cart.forEach((id, qty) {
      final b = byId[id];
      if (b != null) sum += b.priceVnd * qty;
    });
    return sum;
  }

  void checkout(Map<String, Book> byId) {
    if (_cart.isEmpty) return;
    _orders.add(_Order(DateTime.now(), Map<String, int>.from(_cart)));
    _notifications.insert(0, 'Đặt hàng thành công • #${_orders.length}');
    _cart.clear();
    notifyListeners();
  }
}

class _Order {
  final DateTime createdAt;
  final Map<String, int> items;
  _Order(this.createdAt, this.items);
}
