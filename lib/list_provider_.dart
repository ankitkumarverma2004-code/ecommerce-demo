import 'package:flutter/material.dart';

class NumberListProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> cart = [];

  double get totalPrice {
    return cart.fold(
      0,
      (total, product) => total + (product["price"] as num).toDouble(),
    );
  }

  void addCart(Map<String, dynamic> product) {
    cart.add(product);
    notifyListeners();
  }

  void removeCart(int index) {
    cart.removeAt(index);
    notifyListeners();
  }
}
