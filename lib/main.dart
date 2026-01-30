import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/root_screen/main_wrapper.dart';
import 'providers/auth_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://qzrhlmoqyjiomxvoolqu.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InF6cmhsbW9xeWppb214dm9vbHF1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njg4NjE3NDksImV4cCI6MjA4NDQzNzc0OX0._iEQAswqF4X5iU5Q-Rc5DUylIsHyukSdX3E9S4jP26k',
  );

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);

    return ProviderScope(
      key: ValueKey(auth.userId),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MainWrapper(),
      ),
    );
  }
}
