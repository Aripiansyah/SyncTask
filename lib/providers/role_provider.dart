import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final roleProvider = FutureProvider<String>((ref) async {
  final supabase = Supabase.instance.client;

  final user = supabase.auth.currentUser;
  if (user == null) {
    throw Exception('User belum login');
  }

  final data = await supabase
      .from('profiles')
      .select('role')
      .eq('id', user.id)
      .single();

  final role = data['role'];

  if (role == null || role.toString().isEmpty) {
    throw Exception('Role user kosong / tidak ditemukan');
  }

  return role.toString();
});
