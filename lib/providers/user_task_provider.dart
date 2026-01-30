import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/task_model.dart';
import './auth_provider.dart';

final userTaskProvider = FutureProvider.autoDispose<List<TaskModel>>((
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
    // Get all tasks
    final tasksData = await supabase.from('tasks').select().order('created_at');

    // Get user's submitted task_ids
    final submitted = await supabase
        .from('task_submissions')
        .select('task_id')
        .eq('user_id', userId);

    final submittedIds = (submitted as List).map((e) => e['task_id']).toSet();

    // Filter tasks yang belum di-submit
    final filtered = (tasksData as List)
        .where((t) => !submittedIds.contains(t['id']))
        .toList();

    return filtered.map((e) => TaskModel.fromJson(e)).toList();
  } catch (e) {
    throw Exception('Gagal load user tasks: $e');
  }
});
