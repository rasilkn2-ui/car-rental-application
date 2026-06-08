class UserProfileModel {
  final String name;
  final String email;
  final String phone;
  final String license;

  const UserProfileModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.license,
  });

  UserProfileModel copyWith({
    String? name,
    String? email,
    String? phone,
    String? license,
  }) {
    return UserProfileModel(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      license: license ?? this.license,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'license': license,
    };
  }

  factory UserProfileModel.fromMap(Map<String, dynamic> map) {
    return UserProfileModel(
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      license: map['license'] ?? '',
    );
  }
}