import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../models/task.dart';

 String _keyTasks = 'pomodoro_tasks';

class TaskStorageService extends GetxService {
  static TaskStorageService get instance => Get.find<TaskStorageService>();

  late final _box = GetStorage();

  List<Task> getTasks() {
    final list = _box.read<List<dynamic>>(_keyTasks);
    if (list == null) return [];
    return list
        .map((e) => Task.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  Future<void> saveTasks(List<Task> tasks) async {
    await _box.write(_keyTasks, tasks.map((e) => e.toJson()).toList());
  }

  Future<void> addTask(Task task) async {
    final tasks = getTasks();
    tasks.add(task);
    await saveTasks(tasks);
  }

  Future<void> updateTask(Task task) async {
    final tasks = getTasks();
    final index = tasks.indexWhere((e) => e.id == task.id);
    if (index != -1) {
      tasks[index] = task;
      await saveTasks(tasks);
    }
  }

  Future<void> deleteTask(String id) async {
    final tasks = getTasks();
    tasks.removeWhere((e) => e.id == id);
    await saveTasks(tasks);
  }
}
