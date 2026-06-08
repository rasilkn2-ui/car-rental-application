class CarModel {
  final String id;
  final String name;
  final String imageUrl;
  final int price;
  final bool isAvailable;
  final int brandId;
  final String fuel;
  final int seats;
  final String transmission;
  final double rating;
  final String description;
  final bool isPopular;
  final int displayOrder;
  final String brand;

  const CarModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.isAvailable,
    required this.brandId,
    required this.fuel,
    required this.seats,
    required this.transmission,
    required this.rating,
    required this.description,
    required this.isPopular,
    required this.displayOrder,
    required this.brand,
  });

  factory CarModel.fromMap(Map<String, dynamic> map) {
    return CarModel(
      id: map['id']?.toString() ?? '',
      name: map['name']?.toString() ?? '',
      imageUrl: map['image_url']?.toString() ?? '',
      price: _toInt(map['price']),
      isAvailable: map['is_available'] ?? false,
      brandId: _toInt(map['brand_id']),
      fuel: map['fuel']?.toString() ?? '',
      seats: _toInt(map['seats']),
      transmission: map['transmission']?.toString() ?? '',
      rating: _toDouble(map['rating']),
      description: map['description']?.toString() ?? '',
      isPopular: map['is_popular'] ?? false,
      displayOrder: _toInt(map['display_order']),
      brand: map['brand']?.toString() ?? '',
    );
  }

  static int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value.toString()) ?? 0;
  }

  static double _toDouble(dynamic value) {
    if (value is double) return value;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }
}