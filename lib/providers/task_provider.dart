import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/task_model.dart';

final adminTaskProvider =
    StateNotifierProvider<TaskNotifier, AsyncValue<List<TaskModel>>>(
      (ref) => TaskNotifier(),
    );

class TaskNotifier extends StateNotifier<AsyncValue<List<TaskModel>>> {
  TaskNotifier() : super(const AsyncLoading()) {
    loadTasks(isInitial: true);
  }

  final supabase = Supabase.instance.client;

  Future<void> loadTasks({bool isInitial = false}) async {
    try {
      if (isInitial) state = const AsyncLoading();

      final res = await supabase
          .from('tasks')
          .select()
          .order('created_at', ascending: true);

      final tasks = (res as List)
          .map<TaskModel>((e) => TaskModel.fromJson(e))
          .toList();

      state = AsyncData(tasks);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> deleteTask(String taskId) async {
    await supabase.from('tasks').delete().eq('id', taskId);
    await loadTasks();
  }

  Future<void> updateTask({
    required String taskId,
    required String title,
    String? description,
    DateTime? deadline,
  }) async {
    await supabase
        .from('tasks')
        .update({
          'title': title,
          'description': description,
          'deadline': deadline?.toIso8601String(),
        })
        .eq('id', taskId);

    await loadTasks();
  }

  Future<void> submitTask(int taskId) async {
    await supabase.from('submissions').insert({'task_id': taskId});

    await supabase
        .from('tasks')
        .update({'current_stage': 'done'})
        .eq('id', taskId);

    await loadTasks();
  }
}
