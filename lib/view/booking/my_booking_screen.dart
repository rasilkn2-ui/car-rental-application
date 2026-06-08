import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_model/my_booking_view_model.dart';
import '../../view_model/notification_view_model.dart';
import 'booking_card.dart';
import 'booking_details_screen.dart';
import 'booking_empty_view.dart';
import 'booking_tabs.dart';

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key});

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<MyBookingViewModel>().loadBookings();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F9),
      body: SafeArea(
        child: Consumer<MyBookingViewModel>(
          builder: (context, bookingVM, child) {
            final bookings = bookingVM.filteredBookings;

            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.arrow_back_ios_new, size: 24),
                      ),
                      const SizedBox(width: 18),
                      const Text(
                        'My Bookings',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  BookingTabs(
                    tabs: bookingVM.tabs,
                    selectedTab: bookingVM.selectedTab,
                    onTap: bookingVM.changeTab,
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: bookingVM.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : bookings.isEmpty
                            ? const BookingEmptyView()
                            : ListView.builder(
                                itemCount: bookings.length,
                                itemBuilder: (context, index) {
                                  final booking = bookings[index];

                                  return BookingCard(
                                    booking: booking,
                                    onViewDetails: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              BookingDetailsScreen(
                                            booking: booking,
                                          ),
                                        ),
                                      );
                                    },
                                    onCancel: () {
                                      _showCancelDialog(
                                        context,
                                        bookingVM,
                                        booking.id,
                                        booking.carName,
                                      );
                                    },
                                    onDelete: () {
                                      _showDeleteDialog(
                                        context,
                                        bookingVM,
                                        booking.id,
                                      );
                                    },
                                  );
                                },
                              ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _showCancelDialog(
    BuildContext context,
    MyBookingViewModel bookingVM,
    String bookingId,
    String carName,
  ) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Cancel Booking?'),
          content: const Text('Are you sure you want to cancel this booking?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('No'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context);

                await bookingVM.cancelBooking(bookingId);

                if (!context.mounted) return;

                await context
                    .read<NotificationViewModel>()
                    .addBookingCancelledNotification(carName);

                if (!context.mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Booking cancelled successfully'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
              child: const Text(
                'Yes, Cancel',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    MyBookingViewModel bookingVM,
    String bookingId,
  ) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Delete Booking?'),
          content: const Text('Are you sure you want to delete this booking?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('No'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context);

                await bookingVM.deleteBooking(bookingId);

                if (!context.mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Booking deleted successfully'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}