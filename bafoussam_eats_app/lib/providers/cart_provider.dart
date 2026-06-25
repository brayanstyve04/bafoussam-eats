import 'package:flutter/material.dart';

import '../models/cart_item_model.dart';
import '../models/menu_item_model.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItemModel> _items = [];

  List<CartItemModel> get items => List.unmodifiable(_items);

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  int get totalAmount => _items.fold(0, (sum, item) => sum + item.totalPrice);

  bool get isEmpty => _items.isEmpty;

  void addItem(MenuItemModel item) {
    final existing = _items
        .where((entry) => entry.item.name == item.name)
        .firstOrNull;
    if (existing != null) {
      existing.quantity += 1;
    } else {
      _items.add(CartItemModel(item: item));
    }
    notifyListeners();
  }

  void incrementItem(String name) {
    final existing = _items
        .where((entry) => entry.item.name == name)
        .firstOrNull;
    if (existing != null) {
      existing.quantity += 1;
      notifyListeners();
    }
  }

  void decrementItem(String name) {
    final existing = _items
        .where((entry) => entry.item.name == name)
        .firstOrNull;
    if (existing != null) {
      if (existing.quantity > 1) {
        existing.quantity -= 1;
      } else {
        removeItem(name);
      }
      notifyListeners();
    }
  }

  void removeItem(String name) {
    _items.removeWhere((entry) => entry.item.name == name);
    notifyListeners();
  }

  void updateQuantity(String name, int quantity) {
    if (quantity <= 0) {
      removeItem(name);
      return;
    }

    final existing = _items
        .where((entry) => entry.item.name == name)
        .firstOrNull;
    if (existing != null) {
      existing.quantity = quantity;
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

extension on Iterable<CartItemModel> {
  CartItemModel? get firstOrNull => isEmpty ? null : first;
}
