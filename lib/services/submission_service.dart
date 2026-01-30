import 'package:supabase_flutter/supabase_flutter.dart';

class SubmissionService {
  final _client = Supabase.instance.client;

  Future<Map<String, dynamic>?> getMySubmission() async {
    final userId = _client.auth.currentUser!.id;

    return await _client
        .from('submissions')
        .select()
        .eq('user_id', userId)
        .maybeSingle();
  }

  Future<void> insertSubmission({
    required String fileUrl,
    required String note,
  }) async {
    final userId = _client.auth.currentUser!.id;

    await _client.from('submissions').insert({
      'user_id': userId,
      'file_url': fileUrl,
      'note': note,
    });
  }

  Future<void> updateSubmission({
    required String fileUrl,
    required String note,
  }) async {
    final userId = _client.auth.currentUser!.id;

    await _client
        .from('submissions')
        .update({
          'file_url': fileUrl,
          'note': note,
          'updated_at': DateTime.now().toIso8601String(),
        })
        .eq('user_id', userId);
  }
}
