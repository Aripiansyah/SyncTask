import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/auth_provider.dart';
import '../admin/admin_main_screen.dart';
import '../user/user_main_screen.dart';
import '../auth/login_screen.dart';

class MainWrapper extends ConsumerWidget {
  const MainWrapper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);

    if (auth.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (auth.userId == null) {
      return const LoginScreen();
    }

    if (auth.role == 'admin') {
      return const AdminMainScreen();
    }

    return const UserMainScreen();
  }
}
