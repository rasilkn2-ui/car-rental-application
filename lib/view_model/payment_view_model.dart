import 'package:flutter/material.dart';

class PaymentViewModel extends ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void selectMethod(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
}