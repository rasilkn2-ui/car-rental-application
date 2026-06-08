import 'package:supabase_flutter/supabase_flutter.dart';
import '../model/notification_model.dart';

class NotificationService {
  final SupabaseClient _supabase = Supabase.instance.client;

  String? get _userId => _supabase.auth.currentUser?.id;

  Future<List<NotificationModel>> fetchNotifications() async {
    if (_userId == null) return [];

    final response = await _supabase
        .from('notifications')
        .select()
        .eq('user_id', _userId!)
        .order('created_at', ascending: false);

    return (response as List)
        .map((item) => NotificationModel.fromJson(item))
        .toList();
  }

  Future<void> addNotification({
    required String title,
    required String message,
    required String type,
  }) async {
    if (_userId == null) return;

    await _supabase.from('notifications').insert({
      'user_id': _userId,
      'title': title,
      'message': message,
      'type': type,
      'is_read': false,
    });
  }

  Future<void> deleteNotification(String id) async {
    await _supabase.from('notifications').delete().eq('id', id);
  }

  Future<void> clearAllNotifications() async {
    if (_userId == null) return;

    await _supabase.from('notifications').delete().eq('user_id', _userId!);
  }
}