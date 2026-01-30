import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final submissionProvider =
    StateNotifierProvider<SubmissionNotifier, AsyncValue<Set<String>>>(
      (ref) => SubmissionNotifier(),
    );

class SubmissionNotifier extends StateNotifier<AsyncValue<Set<String>>> {
  SubmissionNotifier() : super(const AsyncLoading()) {
    loadSubmittedTasks();
  }

  final supabase = Supabase.instance.client;

  Future<void> loadSubmittedTasks() async {
    try {
      final userId = supabase.auth.currentUser!.id;

      final res = await supabase
          .from('task_submissions')
          .select('task_id')
          .eq('user_id', userId);

      final ids = (res as List).map((e) => e['task_id'] as String).toSet();

      state = AsyncData(ids);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> submitTask(String taskId) async {
    try {
      final userId = supabase.auth.currentUser!.id;

      await supabase.from('task_submissions').insert({
        'task_id': taskId,
        'user_id': userId,
      });

      // update local state biar UI langsung hide
      state.whenData((ids) {
        state = AsyncData({...ids, taskId});
      });
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}
