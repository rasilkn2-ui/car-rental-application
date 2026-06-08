class BrandModel {
  final int id;
  final String name;
  final String logoUrl;
  final bool isActive;

  BrandModel({
    required this.id,
    required this.name,
    required this.logoUrl,
    required this.isActive,
  });

  factory BrandModel.fromJson(Map<String, dynamic> json) {
    return BrandModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      logoUrl: json['logo_url'] ?? '',
      isActive: json['is_active'] ?? false,
    );
  }
}