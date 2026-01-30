import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/task_model.dart';
import './auth_provider.dart';

final taskDoneProvider = FutureProvider.autoDispose<List<TaskModel>>((
  ref,
) async {
  final supabase = Supabase.instance.client;

  // Watch authProvider agar refresh saat user berubah
  final auth = ref.watch(authProvider);

  if (auth.userId == null) {
    return <TaskModel>[];
  }

  final userId = auth.userId!;

  try {
    // Fetch task_submissions untuk user ini saja
    final submissions = await supabase
        .from('task_submissions')
        .select('task_id')
        .eq('user_id', userId);

    final taskIds = (submissions as List)
        .map((e) => e['task_id'] as String)
        .toList();

    if (taskIds.isEmpty) return <TaskModel>[];

    // Fetch tasks berdasarkan task_ids yang sudah di-submit
    final tasks = await supabase.from('tasks').select().inFilter('id', taskIds);

    return (tasks as List).map((e) => TaskModel.fromJson(e)).toList();
  } catch (e) {
    throw Exception('Gagal load submitted tasks: $e');
  }
});
