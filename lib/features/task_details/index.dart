import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gap/gap.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../generated/locale_keys.g.dart';
import '../../core/style/repo.dart';
import '../../core/models/task.dart';
import '../../core/routes/routes.dart';
import '../edit_task/models/nav.dart';
import 'controller.dart';

class TaskDetailsPage extends GetView<TaskDetailsController> {
   const TaskDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tr(LocaleKeys.task_details)),
        actions: [
          IconButton(
            icon:  Icon(Icons.delete_outline, color: Colors.red),
            onPressed: () {
              Get.dialog(
                AlertDialog(
                  title: Text(tr(LocaleKeys.delete_task)),
                  content: Text(tr(LocaleKeys.delete_confirm)),
                  actions: [
                    TextButton(
                      onPressed: () => Get.back(),
                      child: Text(tr(LocaleKeys.cancel)),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.back();
                        controller.deleteTask();
                      },
                      child: Text(
                        tr(LocaleKeys.delete),
                        style:  TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Obx(() {
        final task = controller.task.value;

        return SingleChildScrollView(
          padding:  EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            task.title,
                            style:  TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Container(
                          padding:  EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: _statusColor(
                              task.status,
                            ).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            tr(task.status.displayKey),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: _statusColor(task.status),
                            ),
                          ),
                        ),
                      ],
                    ),
                     Gap(16),
                    Text(
                      tr(LocaleKeys.description_label),
                      style:  TextStyle(
                        fontWeight: FontWeight.bold,
                        color: StyleRepo.grey,
                      ),
                    ),
                     Gap(4),
                    Text(
                      task.description.isEmpty
                          ? tr(LocaleKeys.no_description)
                          : task.description,
                      style:  TextStyle(fontSize: 16),
                    ),
                     Gap(24),
                     Divider(),
                     Gap(16),
                    _InfoRow(
                      icon: Icons.calendar_today_outlined,
                      label: tr(LocaleKeys.date_label),
                      value: controller.formatDate(task.expectedDate),
                    ),
                     Gap(16),
                    _InfoRow(
                      icon: Icons.timer_outlined,
                      label: tr(LocaleKeys.duration_label),
                      value: controller.formatDuration(task.expectedDuration),
                    ),
                  ],
                ),
              ),
               Gap(24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    final result = await Get.toNamed(
                      Pages.editTask.value,
                      arguments: EditTaskNav(task),
                    );
                    if (result != null && result is Task) {
                      controller.updateTaskLocally(result);
                    }
                  },
                  icon:  Icon(Icons.edit_outlined),
                  label: Text(tr(LocaleKeys.edit_task)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: StyleRepo.primary,
                    foregroundColor: StyleRepo.white,
                    padding:  EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Color _statusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        return StyleRepo.statusPending;
      case TaskStatus.inProgress:
        return StyleRepo.primary;
      case TaskStatus.done:
        return StyleRepo.statusDone;
    }
  }
}

class _InfoRow extends StatelessWidget {
   const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: StyleRepo.primary),
         Gap(12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style:  TextStyle(fontSize: 12, color: StyleRepo.grey),
            ),
            Text(
              value,
              style:  TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ],
    );
  }
}
