import 'package:flutter/material.dart';
import 'package:food_app/models/food.dart';

class Additive {
  final String name;
  final double price;
  final IconData icon;
  final Color iconColor;

  Additive({
    required this.name,
    required this.price,
    required this.icon,
    required this.iconColor,
  });
}

class CartItem {
  final Food food;
  int quantity;
  final Additive selectedAdditive;

  CartItem({
    required this.food,
    required this.quantity,
    required this.selectedAdditive,
  });

  double get itemTotalPrice =>
      (food.price + selectedAdditive.price) * quantity;
}