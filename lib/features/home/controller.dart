import 'package:get/get.dart';
import '../../core/models/task.dart';
import '../../core/services/storage/task_storage_service.dart';
import '../../core/services/pomodoro_service.dart';

class HomePageController extends GetxController {
  final TaskStorageService _storage = TaskStorageService.instance;
  final PomodoroService _pomodoro = Get.find<PomodoroService>();

  PomodoroService get pomodoro => _pomodoro;

  final RxList<Task> tasks = <Task>[].obs;

  List<Task> get tasksList => tasks;

  void loadTasks() {
    tasks.assignAll(_storage.getTasks());
  }

  @override
  void onReady() {
    loadTasks();
    super.onReady();
  }

  String formatDuration(int minutes) {
    if (minutes < 60) return '$minutes دقيقة';
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (m == 0) return '$h ساعة';
    return '$h ساعة $m دقيقة';
  }

  String formatDate(DateTime d) {
    return '${d.day}/${d.month}/${d.year}';
  }
}
