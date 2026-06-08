import 'package:flutter/material.dart';

class BookingEmptyView extends StatelessWidget {
  const BookingEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 48,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.calendar_month,
              size: 42,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 24),
          Text(
            'No bookings yet',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Your booked cars will appear here.',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}