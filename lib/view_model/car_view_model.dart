import 'package:flutter/material.dart';
import '../model/car_model.dart';
import '../services/car_services.dart';

class CarViewModel extends ChangeNotifier {
  final CarService _carService = CarService();

  List<CarModel> _popularCars = [];
  List<CarModel> get popularCars => _popularCars;

  List<CarModel> _availableCars = [];
  List<CarModel> get availableCars => _availableCars;

  List<CarModel> _allCars = [];
  List<CarModel> get allCars => _allCars;

  List<CarModel> _searchedCars = [];
  List<CarModel> get searchedCars => _searchedCars;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  bool get isSearching => _searchQuery.trim().isNotEmpty;

  Future<void> fetchPopularCars() async {
    try {
      _isLoading = true;
      _errorMessage = '';
      notifyListeners();

      final cars = await _carService.getPopularCars();
      _popularCars = cars;
    } catch (e) {
      _errorMessage = e.toString();
      _popularCars = [];
      debugPrint('POPULAR CARS ERROR: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchAvailableCars() async {
    try {
      _isLoading = true;
      _errorMessage = '';
      notifyListeners();

      final cars = await _carService.getAvailableCars();
      _availableCars = cars;
    } catch (e) {
      _errorMessage = e.toString();
      _availableCars = [];
      debugPrint('AVAILABLE CARS ERROR: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchAllCars() async {
    try {
      _isLoading = true;
      _errorMessage = '';
      notifyListeners();

      final cars = await _carService.getAllCars();
      _allCars = cars;

      if (_searchQuery.trim().isNotEmpty) {
        _applySearch(_searchQuery);
      }
    } catch (e) {
      _errorMessage = e.toString();
      _allCars = [];
      _searchedCars = [];
      debugPrint('ALL CARS ERROR: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void searchCars(String query) {
    _searchQuery = query;
    _applySearch(query);
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    _searchedCars = [];
    notifyListeners();
  }

  void _applySearch(String query) {
    final safeQuery = query.trim().toLowerCase();

    if (safeQuery.isEmpty) {
      _searchedCars = [];
      return;
    }

    _searchedCars = _allCars.where((car) {
      final name = car.name.toLowerCase();
      final fuel = car.fuel.toLowerCase();
      final transmission = car.transmission.toLowerCase();
      final description = car.description.toLowerCase();

      return name.contains(safeQuery) ||
          fuel.contains(safeQuery) ||
          transmission.contains(safeQuery) ||
          description.contains(safeQuery);
    }).toList();
  }
}