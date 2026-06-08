import 'package:flutter/material.dart';
import '../model/brand_model.dart';
import '../services/brand_services.dart';

class BrandViewModel extends ChangeNotifier {
  final BrandService _brandService = BrandService();

  bool isLoading = false;
  List<BrandModel> brands = [];
  String errorMessage = '';

  Future<void> getBrands() async {
    try {
      isLoading = true;
      errorMessage = '';
      notifyListeners();

      brands = await _brandService.fetchBrands();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}