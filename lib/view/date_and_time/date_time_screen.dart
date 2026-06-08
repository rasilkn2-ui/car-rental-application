import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_strings.dart';
import '../../core/widgets/custom_button.dart';
import '../../model/booking_summary_model.dart';
import '../../model/car_model.dart';
import '../../services/booking_services.dart';
import '../../view/payment/payment_method_screen.dart';
import '../../view_model/booking_view_model.dart';
import 'widgets/date_field_card.dart';
import 'widgets/date_time_header.dart';
import 'widgets/location_field_card.dart';
import 'widgets/time_card.dart';

class DateTimeScreen extends StatefulWidget {
  final CarModel car;
  final String? userId;
  final String? planType;
  final double totalPrice;
  final double rentCharge;
  final double feeCharge;

  const DateTimeScreen({
    super.key,
    required this.car,
    this.userId,
    this.planType,
    required this.totalPrice,
    required this.rentCharge,
    required this.feeCharge,
  });

  @override
  State<DateTimeScreen> createState() => _DateTimeScreenState();
}

class _DateTimeScreenState extends State<DateTimeScreen> {
  final BookingService _bookingService = BookingService();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BookingViewModel>().setBookingBaseData(
            userId: widget.userId,
            carId: widget.car.id,
            planType: widget.planType ?? 'daily',
            totalPrice: widget.totalPrice,
          );
    });
  }

  DateTime _combine(DateTime date, TimeOfDay time) {
    return DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
  }

  Future<void> _onContinue(BookingViewModel bookingVm) async {
    if (!bookingVm.validateFields()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(AppStrings.fillAllFields),
        ),
      );
      return;
    }

    final startDateTime = _combine(
      bookingVm.startDate!,
      bookingVm.startTime!,
    );

    final endDateTime = _combine(
      bookingVm.endDate!,
      bookingVm.endTime!,
    );

    if (!endDateTime.isAfter(startDateTime)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('End date and time must be after start date and time'),
        ),
      );
      return;
    }

    bool isAvailable = false;

    try {
      isAvailable = await _bookingService.isCarAvailable(
        carId: widget.car.id,
        startDateTime: startDateTime,
        endDateTime: endDateTime,
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Availability check failed: $e'),
        ),
      );
      return;
    }

    if (!mounted) return;

    if (!isAvailable) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Car not available for selected time'),
        ),
      );
      return;
    }

    final booking = BookingSummaryModel(
      carId: widget.car.id,
      carName: widget.car.name,
      carImage: widget.car.imageUrl,
      pricePerDay: widget.car.price.toDouble(),
      startDate: bookingVm.formatDate(bookingVm.startDate),
      endDate: bookingVm.formatDate(bookingVm.endDate),
      startTime: bookingVm.formatTime(context, bookingVm.startTime),
      endTime: bookingVm.formatTime(context, bookingVm.endTime),
      deliveryLocation: AppStrings.bangalore,
      returnLocation: AppStrings.mgroad,
      paymentMethod: '',
      rentCharge: widget.rentCharge,
      feeCharge: widget.feeCharge,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentMethodScreen(
          booking: booking,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bookingVm = context.watch<BookingViewModel>();

    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DateTimeHeader(
                      title: AppStrings.dateandtime,
                      onBackTap: () => Navigator.pop(context),
                    ),
                    const SizedBox(height: 40),
                    Row(
                      children: [
                        Expanded(
                          child: DateFieldCard(
                            label: AppStrings.startingdate,
                            text: bookingVm.formatDate(bookingVm.startDate),
                            onTap: () => bookingVm.pickStartDate(context),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: DateFieldCard(
                            label: AppStrings.endingdate,
                            text: bookingVm.formatDate(bookingVm.endDate),
                            onTap: () => bookingVm.pickEndDate(context),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    Row(
                      children: [
                        Expanded(
                          child: TimeFieldCard(
                            label: AppStrings.startingtime,
                            text: bookingVm.formatTime(
                              context,
                              bookingVm.startTime,
                            ),
                            onTap: () => bookingVm.pickStartTime(context),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: TimeFieldCard(
                            label: AppStrings.endtime,
                            text: bookingVm.formatTime(
                              context,
                              bookingVm.endTime,
                            ),
                            onTap: () => bookingVm.pickEndTime(context),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    LocationFieldCard(
                      label: AppStrings.deliverylocation,
                      value: AppStrings.bangalore,
                    ),
                    const SizedBox(height: 28),
                    LocationFieldCard(
                      label: AppStrings.returnlocation,
                      value: AppStrings.mgroad,
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
              color: const Color(0xffF5F5F5),
              child: CustomButton(
                text: AppStrings.continueText,
                onTap: () => _onContinue(bookingVm),
              ),
            ),
          ],
        ),
      ),
    );
  }
}