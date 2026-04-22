import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../generated/locale_keys.g.dart';
import '../../core/models/task.dart';
import '../../core/services/storage/task_storage_service.dart';
import 'models/nav.dart';

class EditTaskController extends GetxController {
  final EditTaskNav nav;
  EditTaskController(this.nav);

  final TaskStorageService _storage = TaskStorageService.instance;

  late final titleController = TextEditingController(text: nav.task.title);
  late final descriptionController = TextEditingController(
    text: nav.task.description,
  );
  late final durationController = TextEditingController(
    text: nav.task.expectedDuration.toString(),
  );
  late final Rx<DateTime?> selectedDate = Rx<DateTime?>(nav.task.expectedDate);
  late final Rx<TaskStatus> selectedStatus = nav.task.status.obs;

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

  Future<void> updateTask() async {
    if (!_validate()) {
      update();
      return;
    }
    final updatedTask = nav.task.copyWith(
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
      expectedDuration: int.parse(durationController.text.trim()),
      expectedDate: selectedDate.value!,
      status: selectedStatus.value,
    );
    await _storage.updateTask(updatedTask);
    Get.back(result: updatedTask);
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    durationController.dispose();
    super.onClose();
  }
}
