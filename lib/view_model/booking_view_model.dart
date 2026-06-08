import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../core/constants/app_strings.dart';
import '../model/booking_model.dart';
import '../services/booking_services.dart';

class BookingViewModel extends ChangeNotifier {
  final BookingService _bookingService = BookingService();

  BookingModel _booking = BookingModel();
  BookingModel get booking => _booking;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  DateTime? get startDate => _booking.startDate;
  DateTime? get endDate => _booking.endDate;
  TimeOfDay? get startTime => _booking.startTime;
  TimeOfDay? get endTime => _booking.endTime;

  Future<void> pickStartDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: startDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      DateTime calculatedEndDate;

      final plan = (_booking.planType ?? 'daily').toLowerCase();

      if (plan == 'weekly') {
        calculatedEndDate = picked.add(const Duration(days: 7));
      } else if (plan == 'monthly') {
        calculatedEndDate = picked.add(const Duration(days: 30));
      } else {
        calculatedEndDate = picked.add(const Duration(days: 1));
      }

      _booking = _booking.copyWith(
        startDate: picked,
        endDate: calculatedEndDate,
      );

      notifyListeners();
    }
  }

  Future<void> pickEndDate(BuildContext context) async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('End date is automatically fixed based on rental plan'),
      ),
    );
  }

  Future<void> pickStartTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: startTime ?? TimeOfDay.now(),
    );

    if (picked != null) {
      _booking = _booking.copyWith(startTime: picked);
      notifyListeners();
    }
  }

  Future<void> pickEndTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: endTime ?? TimeOfDay.now(),
    );

    if (picked != null) {
      _booking = _booking.copyWith(endTime: picked);
      notifyListeners();
    }
  }

  void setBookingBaseData({
    String? userId,
    String? carId,
    String? planType,
    double? totalPrice,
  }) {
    _booking = _booking.copyWith(
      userId: userId,
      carId: carId,
      planType: planType ?? 'daily',
      totalPrice: totalPrice,
      deliveryLocation: AppStrings.bangalore,
      returnLocation: AppStrings.mgroad,
    );

    notifyListeners();
  }

  String formatDate(DateTime? date) {
    if (date == null) return AppStrings.pickDate;
    return DateFormat("dd MMM yy").format(date);
  }

  String formatTime(BuildContext context, TimeOfDay? time) {
    if (time == null) return AppStrings.pickTime;

    final now = DateTime.now();
    final dateTime = DateTime(
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    return DateFormat("hh:mm a").format(dateTime);
  }

  bool validateFields() {
    return startDate != null &&
        endDate != null &&
        startTime != null &&
        endTime != null;
  }

  Future<void> saveBooking() async {
    _isLoading = true;
    notifyListeners();

    try {
      _booking = _booking.copyWith(
        bookingStatus: 'pending',
      );

      await _bookingService.createBooking(_booking);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearBooking() {
    _booking = BookingModel();
    notifyListeners();
  }
}