import 'package:flutter/material.dart';
import 'package:food_app/models/cart.dart';
import 'package:food_app/models/food.dart';

class CartService extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  double get totalPrice =>
      _items.fold(0.0, (sum, item) => sum + item.itemTotalPrice);

  int get totalItemCount =>
      _items.fold(0, (sum, item) => sum + item.quantity);

  void addToCart(Food food, int quantity, Additive additive) {
    // Cek apakah item yang sama (dengan additive yang sama) sudah ada
    for (var item in _items) {
      if (item.food.name == food.name &&
          item.selectedAdditive.name == additive.name) {
        item.quantity += quantity;
        notifyListeners();
        return;
      }
    }

    // Jika tidak ada, tambahkan sebagai item baru
    _items.add(
        CartItem(food: food, quantity: quantity, selectedAdditive: additive));
    notifyListeners();
  }

  void removeFromCart(CartItem item) {
    _items.remove(item);
    notifyListeners();
  }

  void incrementItem(CartItem item) {
    item.quantity++;
    notifyListeners();
  }

  void decrementItem(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      removeFromCart(item);
    }
    notifyListeners();
  }
}