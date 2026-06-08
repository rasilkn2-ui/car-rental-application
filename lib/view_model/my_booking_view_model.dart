import 'package:flutter/material.dart';
import '../model/my_booking_model.dart';
import '../services/my_booking_services.dart';

class MyBookingViewModel extends ChangeNotifier {
  final MyBookingService _service = MyBookingService();

  bool isLoading = false;
  int selectedTab = 0;

  final List<String> tabs = [
    'All',
    'Upcoming',
    'Completed',
    'Cancelled',
  ];

  List<MyBookingModel> bookings = [];

  List<MyBookingModel> get filteredBookings {
    if (selectedTab == 0) return bookings;

    final status = tabs[selectedTab].toLowerCase();
    return bookings.where((booking) => booking.status == status).toList();
  }

  Future<void> loadBookings() async {
    isLoading = true;
    notifyListeners();

    try {
      final data = await _service.fetchBookings();
      bookings = data.map((item) => MyBookingModel.fromJson(item)).toList();
    } catch (e) {
      debugPrint('Load bookings error: $e');
      bookings = [];
    }

    isLoading = false;
    notifyListeners();
  }

  void changeTab(int index) {
    selectedTab = index;
    notifyListeners();
  }

  Future<void> cancelBooking(String id) async {
    await _service.cancelBooking(id);
    await loadBookings();
  }

  Future<void> deleteBooking(String id) async {
    await _service.deleteBooking(id);
    bookings.removeWhere((booking) => booking.id == id);
    notifyListeners();
  }
}