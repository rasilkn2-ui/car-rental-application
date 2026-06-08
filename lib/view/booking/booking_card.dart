import 'package:flutter/material.dart';

import '../../../model/my_booking_model.dart';

class BookingCard extends StatelessWidget {
  final MyBookingModel booking;
  final VoidCallback onCancel;
  final VoidCallback onViewDetails;
  final VoidCallback onDelete;

  const BookingCard({
    super.key,
    required this.booking,
    required this.onCancel,
    required this.onViewDetails,
    required this.onDelete,
  });

  Color get statusColor {
    switch (booking.status) {
      case 'upcoming':
        return Colors.deepPurple;
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Color get statusBgColor {
    switch (booking.status) {
      case 'upcoming':
        return Colors.deepPurple.withOpacity(0.12);
      case 'completed':
        return Colors.green.withOpacity(0.12);
      case 'cancelled':
        return Colors.red.withOpacity(0.12);
      default:
        return Colors.grey.withOpacity(0.12);
    }
  }

  String get statusText {
    if (booking.status.isEmpty) return 'Upcoming';
    return booking.status[0].toUpperCase() + booking.status.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              _carImage(),
              const SizedBox(width: 14),
              Expanded(child: _bookingInfo()),
              _price(),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(),
          _actionRow(),
        ],
      ),
    );
  }

  Widget _carImage() {
    return Container(
      height: 118,
      width: 130,
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F4),
        borderRadius: BorderRadius.circular(16),
      ),
      child: booking.imageUrl.isEmpty
          ? const Icon(Icons.directions_car, size: 50)
          : ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                booking.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.directions_car, size: 50);
                },
              ),
            ),
    );
  }

  Widget _bookingInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          booking.carName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: statusBgColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            statusText,
            style: TextStyle(
              color: statusColor,
              fontWeight: FontWeight.w700,
              fontSize: 10,
            ),
          ),
        ),
        const SizedBox(height: 12),
        _info(Icons.calendar_month, '${booking.startDate} - ${booking.endDate}'),
        _info(Icons.access_time, booking.startTime),
        _info(Icons.location_on_outlined, booking.deliveryLocation),
      ],
    );
  }

  Widget _price() {
    return Column(
      children: [
        Text(
          '₹${booking.totalPrice}',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
          ),
        ),
        const Text(
          'Total',
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }

  Widget _actionRow() {
    return Row(
      children: [
        OutlinedButton.icon(
          onPressed: onViewDetails,
          icon: const Icon(Icons.receipt_long, size: 18),
          label: const Text('View Details'),
        ),
        const Spacer(),
        if (booking.status == 'upcoming')
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2D3F63),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: onCancel,
            child: const Text(
              'Cancel',
              style: TextStyle(color: Colors.white),
            ),
          ),
        if (booking.status == 'completed')
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.refresh),
            label: const Text('Book Again'),
          ),
        if (booking.status == 'cancelled')
          TextButton.icon(
            onPressed: onDelete,
            icon: const Icon(Icons.delete, color: Colors.red),
            label: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
      ],
    );
  }

  Widget _info(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, size: 17, color: Colors.black54),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text.isEmpty ? 'Not added' : text,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}