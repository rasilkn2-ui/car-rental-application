import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../model/user_profile_model.dart';

class ProfileService {
  static const String _profileKey = 'user_profile';

  Future<UserProfileModel> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final user = Supabase.instance.client.auth.currentUser;

    final savedJson = prefs.getString(_profileKey);
    UserProfileModel localProfile = const UserProfileModel(
      name: '',
      email: '',
      phone: '',
      license: '',
    );

    if (savedJson != null && savedJson.isNotEmpty) {
      localProfile = UserProfileModel.fromMap(jsonDecode(savedJson));
    }

    final metadata = user?.userMetadata ?? {};
    final authName =
        metadata['name']?.toString().trim().isNotEmpty == true
            ? metadata['name'].toString()
            : metadata['full_name']?.toString().trim().isNotEmpty == true
                ? metadata['full_name'].toString()
                : _getNameFromEmail(user?.email ?? '');

    final authEmail = user?.email ?? localProfile.email;

    return UserProfileModel(
      name: localProfile.name.isNotEmpty ? localProfile.name : authName,
      email: authEmail,
      phone: localProfile.phone,
      license: localProfile.license,
    );
  }

  Future<void> saveProfile(UserProfileModel profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileKey, jsonEncode(profile.toMap()));
  }

  String _getNameFromEmail(String email) {
    if (email.isEmpty) return 'User';
    final raw = email.split('@').first.replaceAll('.', ' ');
    return raw
        .split(' ')
        .where((e) => e.trim().isNotEmpty)
        .map((e) => e[0].toUpperCase() + e.substring(1))
        .join(' ');
  }
}