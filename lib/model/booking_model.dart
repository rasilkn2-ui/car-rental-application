import 'package:flutter/material.dart';

const Object _unset = Object();

class BookingModel {
  final String? id;
  final String? userId;
  final String? carId;
  final DateTime? startDate;
  final DateTime? endDate;
  final TimeOfDay? startTime;
  final TimeOfDay? endTime;
  final String deliveryLocation;
  final String returnLocation;
  final String? planType;
  final double? totalPrice;
  final String? bookingStatus;

  BookingModel({
    this.id,
    this.userId,
    this.carId,
    this.startDate,
    this.endDate,
    this.startTime,
    this.endTime,
    this.deliveryLocation = '',
    this.returnLocation = '',
    this.planType,
    this.totalPrice,
    this.bookingStatus,
  });

  DateTime? get startDateTime {
    if (startDate == null || startTime == null) return null;

    return DateTime(
      startDate!.month,
      startDate!.day,
      startTime!.hour,
      startTime!.minute,
    );
  }

  DateTime? get endDateTime {
    if (endDate == null || endTime == null) return null;

    return DateTime(
      endDate!.month,
      endDate!.day,
      endTime!.hour,
      endTime!.minute,
    );
  }

  BookingModel copyWith({
    String? id,
    String? userId,
    String? carId,
    DateTime? startDate,
    Object? endDate = _unset,
    Object? startTime = _unset,
    Object? endTime = _unset,
    String? deliveryLocation,
    String? returnLocation,
    String? planType,
    double? totalPrice,
    String? bookingStatus,
  }) {
    return BookingModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      carId: carId ?? this.carId,
      startDate: startDate ?? this.startDate,
      endDate: identical(endDate, _unset) ? this.endDate : endDate as DateTime?,
      startTime: identical(startTime, _unset)
          ? this.startTime
          : startTime as TimeOfDay?,
      endTime:
          identical(endTime, _unset) ? this.endTime : endTime as TimeOfDay?,
      deliveryLocation: deliveryLocation ?? this.deliveryLocation,
      returnLocation: returnLocation ?? this.returnLocation,
      planType: planType ?? this.planType,
      totalPrice: totalPrice ?? this.totalPrice,
      bookingStatus: bookingStatus ?? this.bookingStatus,
    );
  }

  String? _formatTimeOfDay(TimeOfDay? time) {
    if (time == null) return null;
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'user_id': userId,
      'car_id': carId,
      'start_date': startDate?.toIso8601String().split('T').first,
      'end_date': endDate?.toIso8601String().split('T').first,
      'start_time': _formatTimeOfDay(startTime),
      'end_time': _formatTimeOfDay(endTime),
      'start_datetime': startDateTime?.toIso8601String(),
      'end_datetime': endDateTime?.toIso8601String(),
      'delivery_location': deliveryLocation,
      'return_location': returnLocation,
      'plan_type': planType,
      'total_price': totalPrice,
      'booking_status': bookingStatus ?? 'pending',
    };
  }
}