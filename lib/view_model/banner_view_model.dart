import 'package:car_rental_application/model/banner_model.dart';
import 'package:car_rental_application/services/banner_services.dart';
import 'package:flutter/material.dart';

class BannerViewModel extends ChangeNotifier {
  final BannerService _bannerService = BannerService();

  bool isLoading = false;
  List<BannerModel> banners = [];
  String errorMessage = '';

  Future<void> getBanners() async {
    try {
      isLoading = true;
      errorMessage = '';
      notifyListeners();

      banners = await _bannerService.fetchBanners();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}