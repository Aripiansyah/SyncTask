import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/task_model.dart';

class DatabaseService {
  final supabase = Supabase.instance.client;

  Future<List<TaskModel>> getTasks() async {
    final data = await supabase.from('tasks').select().order('created_at');
    return (data as List).map((e) => TaskModel.fromJson((e))).toList();
  }

  Future<void> addTask(String title, String desc, String deadline) async {
    await supabase.from('tasks').insert({
      'title': title,
      'desc': desc,
      'deadline': deadline,
    });
  }

  Future<void> deleteTask(String id) async {
    await supabase.from('tasks').delete().eq('id', id);
  }
}
