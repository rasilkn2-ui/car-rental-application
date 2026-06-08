import 'package:flutter/material.dart';
import '../model/user_profile_model.dart';
import '../services/profile_services.dart';

class ProfileViewModel extends ChangeNotifier {
  final ProfileService _service = ProfileService();

  bool isLoading = false;

  UserProfileModel _profile = const UserProfileModel(
    name: '',
    email: '',
    phone: '',
    license: '',
  );

  UserProfileModel get profile => _profile;

  Future<void> loadProfile() async {
    isLoading = true;
    notifyListeners();

    _profile = await _service.getProfile();

    isLoading = false;
    notifyListeners();
  }

  Future<void> updateProfile({
    required String name,
    required String email,
    required String phone,
    required String license,
  }) async {
    isLoading = true;
    notifyListeners();

    _profile = _profile.copyWith(
      name: name,
      email: email,
      phone: phone,
      license: license,
    );

    await _service.saveProfile(_profile);

    isLoading = false;
    notifyListeners();
  }
}