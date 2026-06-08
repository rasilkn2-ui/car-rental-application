import 'package:supabase_flutter/supabase_flutter.dart';
import '../model/car_model.dart';

class CarService {
  final SupabaseClient _supabase = Supabase.instance.client;

  ///  Popular Cars
  Future<List<CarModel>> getPopularCars() async {
    final response = await _supabase
        .from('cars')
        .select()
        .eq('is_popular', true)
        .order('created_at', ascending: false);

    print('POPULAR CARS RESPONSE: $response');

    return (response as List)
        .map((item) => CarModel.fromMap(item))
        .toList();
  }

  ///  Available Cars (NEW)
  Future<List<CarModel>> getAvailableCars() async {
    final response = await _supabase
        .from('cars')
        .select()
        .eq('is_available', true)
        .order('display_order', ascending: true); 

    print('AVAILABLE CARS RESPONSE: $response');

    return (response as List)
        .map((item) => CarModel.fromMap(item))
        .toList();
  }

  ///  All Cars
  Future<List<CarModel>> getAllCars() async {
    final response = await _supabase
        .from('cars')
        .select()
        .order('created_at', ascending: false);

    return (response as List)
        .map((item) => CarModel.fromMap(item))
        .toList();
  }
}