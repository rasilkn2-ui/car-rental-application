import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../services/auth_services.dart';

class AuthViewModel with ChangeNotifier {
  final AuthService _authService = AuthService();

  bool isLoading = false;
  String? userName;

  Future<void> getUser() async {
    try {
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;

      if (currentUser == null) {
        userName = 'User';
        notifyListeners();
        return;
      }

      final String metadataName =
          currentUser.userMetadata?['full_name']?.toString().trim() ??
              currentUser.userMetadata?['name']?.toString().trim() ??
              '';

      final response = await supabase
          .from('users')
          .select('name')
          .eq('id', currentUser.id)
          .maybeSingle();

      final String tableName = response?['name']?.toString().trim() ?? '';

      if (metadataName.isNotEmpty) {
        userName = metadataName;

        await supabase.from('users').upsert({
          'id': currentUser.id,
          'name': metadataName,
          'email': currentUser.email ?? '',
        });
      } else if (tableName.isNotEmpty) {
        userName = tableName;
      } else {
        userName = 'User';
      }

      notifyListeners();
    } catch (e) {
      userName = 'User';
      notifyListeners();
      debugPrint('GET USER ERROR: $e');
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      isLoading = true;
      notifyListeners();

      await _authService.login(email, password);
      await getUser();

      return true;
    } catch (e) {
      debugPrint('LOGIN ERROR: $e');
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> signup(String name, String email, String password) async {
    try {
      isLoading = true;
      notifyListeners();

      final supabase = Supabase.instance.client;

      final AuthResponse response = await supabase.auth.signUp(
        email: email,
        password: password,
        data: {
          'name': name,
          'full_name': name,
        },
      );

      final user = response.user;

      if (user == null) {
        debugPrint('Signup failed: user is null');
        return false;
      }

      await supabase.from('users').upsert({
        'id': user.id,
        'name': name,
        'email': email,
      });

      userName = name;
      notifyListeners();

      return true;
    } catch (e) {
      debugPrint('SIGNUP ERROR: $e');
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loginWithGoogle() async {
    try {
      await Supabase.instance.client.auth.signInWithOAuth(
        OAuthProvider.google,
      );
    } catch (e) {
      debugPrint('GOOGLE LOGIN ERROR: $e');
    }
  }
}