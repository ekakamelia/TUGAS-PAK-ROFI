import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../models/sale.dart';
import '../models/sale_item.dart';
import '../database/database_helper.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];
  final DatabaseHelper _dbHelper = DatabaseHelper();

  List<CartItem> get items => _items;

  int get itemCount => _items.length;

  double get totalAmount {
    return _items.fold(0.0, (sum, item) => sum + item.total);
  }

  void addItem(Product product, {int quantity = 1}) {
    final existingIndex = _items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (existingIndex >= 0) {
      _items[existingIndex] = _items[existingIndex].copyWith(
        quantity: _items[existingIndex].quantity + quantity,
      );
    } else {
      _items.add(CartItem(product: product, quantity: quantity));
    }
    notifyListeners();
  }

  void removeItem(int productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void updateQuantity(int productId, int quantity) {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index] = _items[index].copyWith(quantity: quantity);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  Future<bool> checkout(String paymentMethod) async {
    if (_items.isEmpty) return false;

    try {
      // Create sale items
      List<SaleItem> saleItems = _items.map((cartItem) {
        return SaleItem(
          productId: cartItem.product.id!,
          productName: cartItem.product.name,
          quantity: cartItem.quantity,
          price: cartItem.product.price,
        );
      }).toList();

      // Create sale
      Sale sale = Sale(
        date: DateTime.now(),
        totalAmount: totalAmount,
        paymentMethod: paymentMethod,
        items: saleItems,
      );

      // For demo purposes, just simulate saving (uncomment below for actual database)
      // await _dbHelper.insertSale(sale);

      // Update product stock in memory (for demo)
      for (var cartItem in _items) {
        cartItem.product.stock -= cartItem.quantity;
      }

      // Clear cart
      clearCart();

      return true;
    } catch (e) {
      return false;
    }
  }

  bool canCheckout() {
    for (var item in _items) {
      if (item.quantity > item.product.stock) {
        return false;
      }
    }
    return _items.isNotEmpty;
  }
}
