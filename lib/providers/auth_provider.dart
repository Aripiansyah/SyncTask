import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;
import 'package:sync_task/providers/auth_state.dart';

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(),
);

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState.loading()) {
    init();
  }

  final supabase = Supabase.instance.client;

  Future<void> init() async {
    final session = supabase.auth.currentSession;

    if (session == null) {
      state = AuthState.unauthenticated();
      return;
    }

    await _loadProfile(session.user.id);
  }

  Future<void> _loadProfile(String userId) async {
    final profile = await supabase
        .from('profiles')
        .select('role, full_name')
        .eq('id', userId)
        .single();

    state = AuthState.authenticated(
      userId: userId,
      role: profile['role'],
      fullName: profile['full_name'],
    );
  }

  Future<void> login(String email, String password) async {
    state = AuthState.loading();

    final res = await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );

    await _loadProfile(res.user!.id);
  }

  Future<void> logout() async {
    await supabase.auth.signOut();
    state = AuthState.unauthenticated();
  }
}
