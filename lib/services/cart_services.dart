import 'package:supabase_flutter/supabase_flutter.dart';
import '../model/car_model.dart';
import '../model/cart_model.dart';

class CartService {
  final SupabaseClient _supabase = Supabase.instance.client;

  String? get _userId => _supabase.auth.currentUser?.id;

  Future<List<CartModel>> getCartItems() async {
    if (_userId == null) return [];

    final response = await _supabase
        .from('cart')
        .select('id, quantity, cars(*)')
        .eq('user_id', _userId!)
        .order('created_at', ascending: false);

    return (response as List).map((item) {
      final carData = item['cars'] as Map<String, dynamic>;
      final car = CarModel.fromMap(carData);

      return CartModel(
        car: car,
        quantity: item['quantity'] ?? 1,
      );
    }).toList();
  }

  Future<void> addToCart(CarModel car) async {
    if (_userId == null) return;

    final existing = await _supabase
        .from('cart')
        .select()
        .eq('user_id', _userId!)
        .eq('car_id', car.id)
        .maybeSingle();

    if (existing != null) {
      final currentQty = existing['quantity'] ?? 1;

      await _supabase
          .from('cart')
          .update({'quantity': currentQty + 1})
          .eq('id', existing['id']);
    } else {
      await _supabase.from('cart').insert({
        'user_id': _userId,
        'car_id': car.id,
        'quantity': 1,
      });
    }
  }

  Future<void> increaseQuantity(String carId) async {
    if (_userId == null) return;

    final existing = await _supabase
        .from('cart')
        .select()
        .eq('user_id', _userId!)
        .eq('car_id', carId)
        .maybeSingle();

    if (existing != null) {
      final currentQty = existing['quantity'] ?? 1;

      await _supabase
          .from('cart')
          .update({'quantity': currentQty + 1})
          .eq('id', existing['id']);
    }
  }

  Future<void> decreaseQuantity(String carId) async {
    if (_userId == null) return;

    final existing = await _supabase
        .from('cart')
        .select()
        .eq('user_id', _userId!)
        .eq('car_id', carId)
        .maybeSingle();

    if (existing != null) {
      final currentQty = existing['quantity'] ?? 1;

      if (currentQty > 1) {
        await _supabase
            .from('cart')
            .update({'quantity': currentQty - 1})
            .eq('id', existing['id']);
      } else {
        await _supabase
            .from('cart')
            .delete()
            .eq('id', existing['id']);
      }
    }
  }

  Future<void> removeFromCart(String carId) async {
    if (_userId == null) return;

    await _supabase
        .from('cart')
        .delete()
        .eq('user_id', _userId!)
        .eq('car_id', carId);
  }

  Future<void> clearCart() async {
    if (_userId == null) return;

    await _supabase
        .from('cart')
        .delete()
        .eq('user_id', _userId!);
  }
}