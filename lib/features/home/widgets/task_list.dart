import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:gap/gap.dart';
import '../../../../generated/locale_keys.g.dart';
import '../../../../core/style/repo.dart';
import '../../../../core/models/task.dart';
import '../../../../core/routes/routes.dart';
import '../../task_details/models/nav.dart';
import '../controller.dart';

class TaskList extends StatelessWidget {
  const TaskList({super.key, required this.controller});

  final HomePageController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final list = controller.tasks;

      if (list.isEmpty) {
        return Container(
          padding: EdgeInsets.symmetric(vertical: 32),
          alignment: Alignment.center,
          child: Text(
            tr(LocaleKeys.no_tasks),
            style: TextStyle(fontSize: 16, color: StyleRepo.grey),
          ),
        );
      }

      return ListView.separated(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: list.length,
        separatorBuilder: (_, _) => SizedBox(height: 12),
        itemBuilder: (context, index) {
          final task = list[index];
          return _TaskItem(task: task);
        },
      );
    });
  }
}

class _TaskItem extends StatelessWidget {
  const _TaskItem({required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final result = await Get.toNamed(
          Pages.taskDetails.value,
          arguments: TaskDetailsNav(task),
        );
        if (result == true) {
          Get.find<HomePageController>().loadTasks();
        }
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: StyleRepo.cardBackground,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: StyleRepo.black.withValues(alpha: 0.03),
              blurRadius: 15,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: statusColor(task.status).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                _getStatusIcon(task.status),
                color: statusColor(task.status),
                size: 24,
              ),
            ),
            Gap(16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: StyleRepo.black,
                    ),
                  ),
                  Gap(4),
                  Text(
                    task.description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, color: StyleRepo.grey),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: StyleRepo.greyLight, size: 20),
          ],
        ),
      ),
    );
  }

  IconData _getStatusIcon(TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        return Icons.timer_outlined;
      case TaskStatus.inProgress:
        return Icons.play_circle_outline;
      case TaskStatus.done:
        return Icons.check_circle_outline;
    }
  }

  Color statusColor(TaskStatus status) {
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
