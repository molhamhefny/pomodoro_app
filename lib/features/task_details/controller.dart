import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../generated/locale_keys.g.dart';
import '../../core/models/task.dart';
import '../../core/services/storage/task_storage_service.dart';
import '../home/controller.dart';
import 'models/nav.dart';

class TaskDetailsController extends GetxController {
  final TaskDetailsNav nav;
  TaskDetailsController(this.nav);

  final TaskStorageService _storage = TaskStorageService.instance;

  late Rx<Task> task = nav.task.obs;

  String formatDuration(int minutes) {
    if (minutes < 60) {
      return tr(LocaleKeys.minutes_unit, args: [minutes.toString()]);
    }
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (m == 0) return tr(LocaleKeys.hours_unit, args: [h.toString()]);
    return tr(
      LocaleKeys.hours_minutes_unit,
      args: [h.toString(), m.toString()],
    );
  }

  String formatDate(DateTime d) {
    return '${d.day}/${d.month}/${d.year}';
  }

  Future<void> deleteTask() async {
    await _storage.deleteTask(task.value.id);
    Get.back(result: true);
  }

  void updateTaskLocally(Task newTask) {
    task.value = newTask;
    try {
      Get.find<HomePageController>().loadTasks();
    } catch (e) {
      // Ignore if controller not found (rare case)
    }
  }
}
