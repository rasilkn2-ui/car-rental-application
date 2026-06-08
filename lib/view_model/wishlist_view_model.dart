import 'package:flutter/material.dart';

import '../model/car_model.dart';
import '../services/wishlist_services.dart';

class WishlistViewModel extends ChangeNotifier {
  final WishlistService _wishlistService = WishlistService();

  List<CarModel> _wishlistCars = [];
  Set<String> _wishlistIds = {};
  bool _isLoading = false;
  bool _isToggling = false;
  String? _error;
  String? _message;

  List<CarModel> get wishlistCars => _wishlistCars;
  Set<String> get wishlistIds => _wishlistIds;
  bool get isLoading => _isLoading;
  bool get isToggling => _isToggling;
  String? get error => _error;
  String? get message => _message;

  bool isInWishlist(String carId) => _wishlistIds.contains(carId);

  Future<void> loadWishlist() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _wishlistCars = await _wishlistService.getWishlistCars();
      _wishlistIds = _wishlistCars.map((e) => e.id).toSet();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadWishlistIds() async {
    try {
      _wishlistIds = await _wishlistService.getWishlistCarIds();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> toggleWishlist(CarModel car) async {
    try {
      _isToggling = true;
      _error = null;
      _message = null;
      notifyListeners();

      final added = await _wishlistService.toggleWishlist(car.id);

      if (added) {
        _wishlistIds.add(car.id);

        final alreadyExists = _wishlistCars.any((item) => item.id == car.id);
        if (!alreadyExists) {
          _wishlistCars.insert(0, car);
        }

        _message = '${car.name} added to wishlist';
      } else {
        _wishlistIds.remove(car.id);
        _wishlistCars.removeWhere((item) => item.id == car.id);

        _message = '${car.name} removed from wishlist';
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isToggling = false;
      notifyListeners();
    }
  }

  Future<void> removeFromWishlist(String carId) async {
    try {
      _isToggling = true;
      _error = null;
      _message = null;
      notifyListeners();

      await _wishlistService.removeFromWishlist(carId);
      _wishlistIds.remove(carId);

      String carName = 'Item';
      final carIndex = _wishlistCars.indexWhere((item) => item.id == carId);
      if (carIndex != -1) {
        carName = _wishlistCars[carIndex].name;
      }

      _wishlistCars.removeWhere((item) => item.id == carId);
      _message = '$carName removed from wishlist';
    } catch (e) {
      _error = e.toString();
    } finally {
      _isToggling = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void clearMessage() {
    _message = null;
    notifyListeners();
  }
}