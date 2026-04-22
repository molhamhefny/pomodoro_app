import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gap/gap.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../generated/locale_keys.g.dart';
import '../../core/style/repo.dart';
import '../../core/models/task.dart';
import 'controller.dart';

class EditTaskPage extends GetView<EditTaskController> {
   const EditTaskPage({super.key});

  @override
  EditTaskController get controller => Get.find<EditTaskController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr(LocaleKeys.edit_task))),
      body: SingleChildScrollView(
        padding:  EdgeInsets.all(16),
        child: GetBuilder<EditTaskController>(
          builder: (controller) {
            return Container(
              padding:  EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: StyleRepo.cardBackground,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset:  Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: controller.titleController,
                    decoration: InputDecoration(
                      labelText: tr(LocaleKeys.task_title),
                      errorText: controller.titleError,
                      border:  OutlineInputBorder(),
                    ),
                  ),
                   Gap(16),
                  TextField(
                    controller: controller.descriptionController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: tr(LocaleKeys.task_description),
                      errorText: controller.descriptionError,
                      border:  OutlineInputBorder(),
                    ),
                  ),
                   Gap(16),
                  TextField(
                    controller: controller.durationController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: tr(LocaleKeys.expected_duration),
                      errorText: controller.durationError,
                      border:  OutlineInputBorder(),
                    ),
                  ),
                   Gap(16),
                  Obx(
                    () => InkWell(
                      onTap: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate:
                              controller.selectedDate.value ?? DateTime.now(),
                          firstDate: DateTime.now().subtract(
                             Duration(days: 365),
                          ),
                          lastDate: DateTime.now().add(
                             Duration(days: 365 * 2),
                          ),
                        );
                        if (date != null) controller.setDate(date);
                      },
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: tr(LocaleKeys.expected_date),
                          errorText: controller.dateError,
                          border:  OutlineInputBorder(),
                          suffixIcon:  Icon(Icons.calendar_today),
                        ),
                        child: Text(
                          controller.selectedDate.value != null
                              ? '${controller.selectedDate.value!.day}/${controller.selectedDate.value!.month}/${controller.selectedDate.value!.year}'
                              : 'mm/dd/yyyy',
                        ),
                      ),
                    ),
                  ),
                   Gap(16),
                  Obx(
                    () => DropdownButtonFormField<TaskStatus>(
                      initialValue: controller.selectedStatus.value,
                      decoration: InputDecoration(
                        labelText: tr(LocaleKeys.status),
                        border:  OutlineInputBorder(),
                      ),
                      items: TaskStatus.values
                          .map(
                            (s) => DropdownMenuItem(
                              value: s,
                              child: Text(tr(s.displayKey)),
                            ),
                          )
                          .toList(),
                      onChanged: (s) => controller.setStatus(s!),
                    ),
                  ),
                   Gap(24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => controller.updateTask(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: StyleRepo.primary,
                        foregroundColor: StyleRepo.white,
                        padding:  EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text(tr(LocaleKeys.save_edits)),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
