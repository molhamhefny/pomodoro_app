import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../generated/locale_keys.g.dart';
import '../../core/models/task.dart';
import '../../core/services/storage/task_storage_service.dart';
import '../home/controller.dart';

class AddTaskPageController extends GetxController {
  final TaskStorageService _storage = TaskStorageService.instance;

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final durationController = TextEditingController();
  final Rx<DateTime?> selectedDate = Rx<DateTime?>(null);
  final Rx<TaskStatus> selectedStatus = TaskStatus.pending.obs;

  String? titleError;
  String? descriptionError;
  String? durationError;
  String? dateError;

  void setDate(DateTime d) => selectedDate.value = d;
  void setStatus(TaskStatus s) => selectedStatus.value = s;

  bool _validate() {
    titleError = null;
    descriptionError = null;
    durationError = null;
    dateError = null;
    if (titleController.text.trim().isEmpty) {
      titleError = tr(LocaleKeys.error_title_required);
    }
    final dur = int.tryParse(durationController.text.trim());
    if (dur == null || dur <= 0) {
      durationError = tr(LocaleKeys.error_duration_required);
    }
    if (selectedDate.value == null) {
      dateError = tr(LocaleKeys.error_date_required);
    }
    return titleError == null &&
        descriptionError == null &&
        durationError == null &&
        dateError == null;
  }

  Future<void> saveTask() async {
    if (!_validate()) {
      update();
      return;
    }
    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
      expectedDuration: int.parse(durationController.text.trim()),
      expectedDate: selectedDate.value!,
      status: selectedStatus.value,
    );
    await _storage.addTask(task);
    try {
      Get.find<HomePageController>().loadTasks();
    } catch (_) {}
    Get.back();
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    durationController.dispose();
    super.onClose();
  }
}
