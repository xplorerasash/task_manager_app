import 'package:flutter/material.dart';
import '../data/network_caller.dart';
import '../data/urls.dart';
import '../models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  List<TaskModel> tasks = [];
  bool loading = false;

  Future<void> loadTasks() async {
    loading = true;
    notifyListeners();
    final res = await NetworkCaller.get(Urls.listTask);
    loading = false;
    if (res['status'] == 'success') {
      final data = res['data'] as List<dynamic>;
      tasks = data.map((e) => TaskModel.fromJson(e)).toList();
    } else {
      tasks = [];
    }
    notifyListeners();
  }

  Future<Map<String, dynamic>> createTask(TaskModel t) async {
    final res = await NetworkCaller.post(Urls.createTask, t.toJson());
    if (res['status'] == 'success') {
      // refresh list or insert new
      await loadTasks();
    }
    return res;
  }

  Future<Map<String, dynamic>> updateTask(TaskModel t) async {
    final res = await NetworkCaller.post(Urls.updateTask, {
      'id': t.id,
      'title': t.title,
      'description': t.description,
      'status': t.status,
    });
    if (res['status'] == 'success') {
      await loadTasks();
    }
    return res;
  }

  Future<Map<String, dynamic>> deleteTask(int id) async {
    final res = await NetworkCaller.post(Urls.deleteTask, {'id': id});
    if (res['status'] == 'success') {
      tasks.removeWhere((e) => e.id == id);
      notifyListeners();
    }
    return res;
  }

  Future<Map<String, dynamic>> changeStatus(int id, String status) async {
    final res = await NetworkCaller.post(Urls.updateTaskStatus, {'id': id, 'status': status});
    if (res['status'] == 'success') {
      await loadTasks();
    }
    return res;
  }
}
