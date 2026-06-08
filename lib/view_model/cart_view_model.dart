import 'package:flutter/material.dart';
import '../model/car_model.dart';
import '../model/cart_model.dart';
import '../services/cart_services.dart';

class CartViewModel extends ChangeNotifier {
  final CartService _cartService = CartService();

  List<CartModel> _cartItems = [];
  List<CartModel> get cartItems => _cartItems;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  double get totalPrice {
    double total = 0;
    for (final item in _cartItems) {
      total += item.totalPrice;
    }
    return total;
  }

  int get cartCount => _cartItems.length;

  Future<void> loadCart() async {
    try {
      _isLoading = true;
      _errorMessage = '';
      notifyListeners();

      _cartItems = await _cartService.getCartItems();
    } catch (e) {
      _errorMessage = e.toString();
      _cartItems = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addToCart(CarModel car) async {
    try {
      await _cartService.addToCart(car);
      await loadCart();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> increaseQuantity(String carId) async {
    try {
      final index = _cartItems.indexWhere((item) => item.car.id == carId);
      if (index == -1) return;

      _cartItems[index].quantity++;
      notifyListeners();

      await _cartService.increaseQuantity(carId);
    } catch (e) {
      _errorMessage = e.toString();
      await loadCart();
    }
  }

  Future<void> decreaseQuantity(String carId) async {
    try {
      final index = _cartItems.indexWhere((item) => item.car.id == carId);
      if (index == -1) return;

      if (_cartItems[index].quantity <= 1) {
        return;
      }

      _cartItems[index].quantity--;
      notifyListeners();

      await _cartService.decreaseQuantity(carId);
    } catch (e) {
      _errorMessage = e.toString();
      await loadCart();
    }
  }

  Future<void> removeFromCart(String carId) async {
    try {
      await _cartService.removeFromCart(carId);
      await loadCart();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> clearCart() async {
    try {
      await _cartService.clearCart();
      await loadCart();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }
}