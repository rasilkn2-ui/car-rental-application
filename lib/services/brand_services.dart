import 'package:supabase_flutter/supabase_flutter.dart';
import '../model/brand_model.dart';

class BrandService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<List<BrandModel>> fetchBrands() async {
    final response = await _supabase
        .from('brands')
        .select()
        .eq('is_active', true);

    print('BRAND RESPONSE: $response');

    final brands = (response as List)
        .map((item) => BrandModel.fromJson(item))
        .toList();

    const brandOrder = [
      'Ferrari',
      'Lamborghini',
      'Mercedes',
      'BMW',
      'Audi',
      'Land Rover',
    ];

    brands.sort((a, b) {
      final indexA = brandOrder.indexOf(a.name);
      final indexB = brandOrder.indexOf(b.name);

      final safeA = indexA == -1 ? 999 : indexA;
      final safeB = indexB == -1 ? 999 : indexB;

      return safeA.compareTo(safeB);
    });

    return brands;
  }
}