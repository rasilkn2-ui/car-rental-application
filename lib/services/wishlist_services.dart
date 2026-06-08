import 'package:supabase_flutter/supabase_flutter.dart';
import '../model/car_model.dart';

class WishlistService {
  final SupabaseClient _client = Supabase.instance.client;

  String? get _userId => _client.auth.currentUser?.id;

  Future<List<CarModel>> getWishlistCars() async {
    final userId = _userId;
    if (userId == null) {
      throw Exception('User not logged in');
    }

    final response = await _client
        .from('wishlist')
        .select('''
          car_id,
          cars (
            id,
            name,
            image_url,
            price,
            rating,
            description,
            transmission,
            fuel,
            seats,
            is_popular,
            brand_id
          )
        ''')
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    final List<CarModel> cars = [];

    for (final item in response) {
      final carMap = item['cars'];
      if (carMap != null) {
        cars.add(CarModel.fromMap(carMap));
      }
    }

    return cars;
  }

  Future<Set<String>> getWishlistCarIds() async {
    final userId = _userId;
    if (userId == null) {
      throw Exception('User not logged in');
    }

    final response = await _client
        .from('wishlist')
        .select('car_id')
        .eq('user_id', userId);

    return response
        .map<String>((item) => item['car_id'].toString())
        .toSet();
  }

  Future<bool> isWishlisted(String carId) async {
    final userId = _userId;
    if (userId == null) return false;

    final response = await _client
        .from('wishlist')
        .select('id')
        .eq('user_id', userId)
        .eq('car_id', carId)
        .maybeSingle();

    return response != null;
  }

  /// ✅ FIXED: Added check for user profile existence to prevent Foreign Key Error (23503)
  Future<void> addToWishlist(String carId) async {
    final userId = _userId;
    final userEmail = _client.auth.currentUser?.email;
    if (userId == null) throw Exception('User not logged in');

    // 1. Check if user exists in our 'users' table to satisfy Foreign Key
    final userCheck = await _client.from('users').select('id').eq('id', userId).maybeSingle();
    
    if (userCheck == null) {
      // Create the user profile on the fly if it's missing
      await _client.from('users').insert({
        'id': userId,
        'name': userEmail?.split('@')[0] ?? 'User', 
      });
    }

    // 2. Proceed with wishlist insert
    final alreadyExists = await isWishlisted(carId);
    if (!alreadyExists) {
      await _client.from('wishlist').insert({
        'user_id': userId,
        'car_id': carId,
      });
    }
  }

  Future<void> removeFromWishlist(String carId) async {
    final userId = _userId;
    if (userId == null) {
      throw Exception('User not logged in');
    }

    await _client
        .from('wishlist')
        .delete()
        .eq('user_id', userId)
        .eq('car_id', carId);
  }

  /// ✅ FIXED: Integrated the safety check into toggle
  Future<bool> toggleWishlist(String carId) async {
    final userId = _userId;
    if (userId == null) throw Exception('User not logged in');

    final exists = await isWishlisted(carId);

    if (exists) {
      await removeFromWishlist(carId);
      return false;
    } else {
      await addToWishlist(carId);
      return true;
    }
  }
}