import 'package:car_rental_application/model/banner_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class BannerService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<List<BannerModel>> fetchBanners() async {
    try {
      final response = await _supabase
    .from('banner')
    .select()
    .eq('is_active', true);

      return (response as List)
          .map((item) => BannerModel.fromJson(item))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch banners: $e');
    }
  }
}