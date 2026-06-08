import 'package:car_rental_application/core/constants/app_colors.dart';
import 'package:car_rental_application/services/booking_services.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/widgets/custom_button.dart';
import '../../model/booking_model.dart';
import '../../model/booking_summary_model.dart';
import '../../view_model/notification_view_model.dart';
import '../../view_model/profile_view_model.dart';
import '../booking/booking_success_screen.dart';
import 'widgets/summary_car_card.dart';
import 'widgets/summary_expand_tile.dart';
import 'widgets/summary_payment_tile.dart';
import 'widgets/summary_price_details.dart';

class SummaryScreen extends StatelessWidget {
  final BookingSummaryModel booking;

  const SummaryScreen({
    super.key,
    required this.booking,
  });

  // 🔥 FIX DATE FORMAT
  DateTime _parseDisplayDate(String date) {
    final parts = date.split(' ');

    final day = int.parse(parts[0]);
    final monthText = parts[1];
    final year = 2000 + int.parse(parts[2]);

    const months = {
      'Jan': 1,
      'Feb': 2,
      'Mar': 3,
      'Apr': 4,
      'May': 5,
      'Jun': 6,
      'Jul': 7,
      'Aug': 8,
      'Sep': 9,
      'Oct': 10,
      'Nov': 11,
      'Dec': 12,
    };

    return DateTime(year, months[monthText]!, day);
  }

  // 🔥 FIX TIME FORMAT
  TimeOfDay _parseTime(String time) {
    final cleanTime = time.trim();
    final parts = cleanTime.split(' ');
    final hourMinute = parts[0].split(':');

    int hour = int.parse(hourMinute[0]);
    final minute = int.parse(hourMinute[1]);

    final period = parts[1].toLowerCase();

    if (period == 'pm' && hour != 12) hour += 12;
    if (period == 'am' && hour == 12) hour = 0;

    return TimeOfDay(hour: hour, minute: minute);
  }

  Future<void> _confirmBooking(BuildContext context) async {
    try {
      final user = Supabase.instance.client.auth.currentUser;

      if (user == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('User not logged in')),
        );
        return;
      }

      final bookingModel = BookingModel(
        userId: user.id,
        carId: booking.carId,
        startDate: _parseDisplayDate(booking.startDate),
        endDate: _parseDisplayDate(booking.endDate),
        startTime: _parseTime(booking.startTime),
        endTime: _parseTime(booking.endTime),
        deliveryLocation: booking.deliveryLocation,
        returnLocation: booking.returnLocation,
        planType: 'daily',
        totalPrice: booking.total,
        bookingStatus: 'upcoming',
      );

      final bookingService = BookingService();

      final success = await bookingService.createBooking(bookingModel);

      if (!context.mounted) return;

      if (!success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('This car is already booked for selected time'),
          ),
        );
        return;
      }

      await context
          .read<NotificationViewModel>()
          .addBookingCompletedNotification(booking.carName);

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Booking confirmed successfully'),
          duration: Duration(seconds: 1),
        ),
      );

      Future.delayed(const Duration(seconds: 1), () {
        if (!context.mounted) return;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const BookingSuccessScreen(),
          ),
        );
      });
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Booking failed: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileVm = context.watch<ProfileViewModel>();
    final profile = profileVm.profile;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildAppBar(context),
                    const SizedBox(height: 18),
                    SummaryCarCard(
                      carName: booking.carName,
                      carImage: booking.carImage,
                      pricePerDay: booking.pricePerDay,
                    ),
                    const SizedBox(height: 18),
                    SummaryExpandTile(
                      title: 'Schedule',
                      child: _buildScheduleContent(),
                    ),
                    const SizedBox(height: 14),
                    SummaryExpandTile(
                      title: 'Location',
                      child: _buildLocationContent(),
                    ),
                    const SizedBox(height: 14),
                    SummaryExpandTile(
                      title: 'Personal Information',
                      child: _buildPersonalInfoContent(
                        name: profile.name,
                        email: profile.email,
                        phone: profile.phone,
                        license: profile.license,
                      ),
                    ),
                    const SizedBox(height: 14),
                    SummaryPriceDetails(
                      rentCharge: booking.rentCharge,
                      feeCharge: booking.feeCharge,
                      total: booking.total,
                    ),
                    const SizedBox(height: 14),
                    SummaryPaymentTile(
                      paymentMethod: booking.paymentMethod,
                      onChangeTap: () {
                        Navigator.pop(context);
                      },
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'By confirming, you agree to our Terms & Policies.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.black54,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: CustomButton(
                text: 'Confirm Booking',
                onTap: () => _confirmBooking(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
        const SizedBox(width: 4),
        const Text(
          'Summary',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1E2746),
          ),
        ),
      ],
    );
  }

  Widget _buildScheduleContent() {
    return Column(
      children: [
        _infoRow('Starting Date', booking.startDate),
        const SizedBox(height: 12),
        _infoRow('Ending Date', booking.endDate),
        const SizedBox(height: 12),
        _infoRow('Starting Time', booking.startTime),
        const SizedBox(height: 12),
        _infoRow('End Time', booking.endTime),
      ],
    );
  }

  Widget _buildLocationContent() {
    return Column(
      children: [
        _infoRow('Delivery Location', booking.deliveryLocation),
        const SizedBox(height: 12),
        _infoRow('Return Location', booking.returnLocation),
      ],
    );
  }

  Widget _buildPersonalInfoContent({
    required String name,
    required String email,
    required String phone,
    required String license,
  }) {
    return Column(
      children: [
        _infoRow('Name', name.isEmpty ? 'Not added' : name),
        const SizedBox(height: 12),
        _infoRow('Email', email.isEmpty ? 'Not added' : email),
        const SizedBox(height: 12),
        _infoRow('Phone', phone.isEmpty ? 'Not added' : phone),
        const SizedBox(height: 12),
        _infoRow(
          'Driving License',
          license.isEmpty ? 'Not added' : license,
        ),
      ],
    );
  }

  Widget _infoRow(String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 4,
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 6,
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}