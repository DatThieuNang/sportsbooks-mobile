import 'package:flutter/foundation.dart';
import '../models/book.dart';

class CartService {
  CartService._();
  static final CartService I = CartService._();

  final List<Book> _items = [];
  final ValueNotifier<int> count = ValueNotifier<int>(0);

  List<Book> get items => List.unmodifiable(_items);
  ValueListenable<int> get countListenable => count;

  void add(Book b) {
    _items.add(b);
    count.value = _items.length;
  }

  void remove(Book b) {
    _items.removeWhere((e) => e.id == b.id);
    count.value = _items.length;
  }

  void clear() {
    _items.clear();
    count.value = 0;
  }

  double get total => _items.fold(0.0, (s, b) => s + b.price);
}
