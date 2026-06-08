import 'package:supabase_flutter/supabase_flutter.dart';

class MyBookingService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> fetchBookings() async {
    final user = _supabase.auth.currentUser;

    if (user == null) return [];

    final bookingsResponse = await _supabase
        .from('bookings')
        .select()
        .eq('user_id', user.id)
        .order('created_at', ascending: false);

    final bookings = List<Map<String, dynamic>>.from(bookingsResponse);

    final carIds = bookings
        .map((booking) => booking['car_id'])
        .where((id) => id != null)
        .toSet()
        .toList();

    if (carIds.isEmpty) return bookings;

    final carsResponse = await _supabase
        .from('cars')
        .select('id, name, image_url')
        .inFilter('id', carIds);

    final cars = List<Map<String, dynamic>>.from(carsResponse);

    for (final booking in bookings) {
      final car = cars.firstWhere(
        (car) => car['id'].toString() == booking['car_id'].toString(),
        orElse: () => {},
      );

      booking['cars'] = car.isEmpty ? null : car;
    }

    return bookings;
  }

  Future<void> cancelBooking(String bookingId) async {
    final user = _supabase.auth.currentUser;

    if (user == null) return;

    await _supabase
        .from('bookings')
        .update({'booking_status': 'cancelled'})
        .eq('id', bookingId)
        .eq('user_id', user.id);
  }

  Future<void> deleteBooking(String bookingId) async {
    final user = _supabase.auth.currentUser;

    if (user == null) return;

    await _supabase
        .from('bookings')
        .delete()
        .eq('id', bookingId)
        .eq('user_id', user.id);
  }
}