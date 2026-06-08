import 'dart:math';

import 'package:car_rental_application/services/notification_services.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/notification_model.dart';

class NotificationViewModel extends ChangeNotifier {
  final NotificationService _service = NotificationService();

  List<NotificationModel> notifications = [];

  bool isLoading = false;
  int unreadCount = 0;

  static const String _seenNotificationCountKey = 'seen_notification_count';

  Future<void> fetchNotifications() async {
    try {
      isLoading = true;
      notifyListeners();

      notifications = await _service.fetchNotifications();

      await _updateUnreadCount();

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      notifyListeners();
      debugPrint('Fetch notification error: $e');
    }
  }

  Future<void> _updateUnreadCount() async {
    final prefs = await SharedPreferences.getInstance();

    final seenCount = prefs.getInt(_seenNotificationCountKey) ?? 0;

    unreadCount = max(notifications.length - seenCount, 0);
  }

  Future<void> markNotificationsAsSeen() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setInt(
      _seenNotificationCountKey,
      notifications.length,
    );

    unreadCount = 0;
    notifyListeners();
  }

  Future<void> addBookingCompletedNotification(String carName) async {
    try {
      await _service.addNotification(
        title: 'Booking Completed',
        message: 'Your booking for $carName has been completed successfully.',
        type: 'booking_completed',
      );

      await fetchNotifications();
    } catch (e) {
      debugPrint('Add completed notification error: $e');
    }
  }

  Future<void> addBookingCancelledNotification(String carName) async {
    try {
      await _service.addNotification(
        title: 'Booking Cancelled',
        message: 'Your booking for $carName has been cancelled.',
        type: 'booking_cancelled',
      );

      await fetchNotifications();
    } catch (e) {
      debugPrint('Add cancelled notification error: $e');
    }
  }

  Future<void> deleteNotification(String id) async {
    try {
      await _service.deleteNotification(id);

      notifications.removeWhere((item) => item.id == id);

      await _updateUnreadCount();

      notifyListeners();
    } catch (e) {
      debugPrint('Delete notification error: $e');
    }
  }

  Future<void> clearAllNotifications() async {
    try {
      await _service.clearAllNotifications();

      notifications.clear();

      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_seenNotificationCountKey, 0);

      unreadCount = 0;

      notifyListeners();
    } catch (e) {
      debugPrint('Clear all notification error: $e');
    }
  }
}