import 'package:supabase_flutter/supabase_flutter.dart';
import '../model/booking_model.dart';

class BookingService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<bool> isCarAvailable({
    required String carId,
    required DateTime startDateTime,
    required DateTime endDateTime,
  }) async {
    final response = await _supabase
        .from('bookings')
        .select('id')
        .eq('car_id', carId)
        .inFilter('booking_status', ['pending', 'confirmed'])
        .lt('start_datetime', endDateTime.toIso8601String())
        .gt('end_datetime', startDateTime.toIso8601String());

    return response.isEmpty;
  }

  Future<bool> createBooking(BookingModel booking) async {
    if (booking.carId == null ||
        booking.startDateTime == null ||
        booking.endDateTime == null) {
      return false;
    }

    final available = await isCarAvailable(
      carId: booking.carId!,
      startDateTime: booking.startDateTime!,
      endDateTime: booking.endDateTime!,
    );

    if (!available) return false;

    await _supabase.from('bookings').insert(booking.toMap());
    return true;
  }
}