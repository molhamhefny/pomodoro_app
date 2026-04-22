import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gap/gap.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../generated/locale_keys.g.dart';
import '../../core/style/repo.dart';
import '../../core/routes/routes.dart';
import 'controller.dart';
import 'widgets/pomodoro_card.dart';
import 'widgets/task_list.dart';

class HomePage extends GetView<HomePageController> {
  const HomePage({super.key});

  @override
  HomePageController get controller => Get.find<HomePageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StyleRepo.scaffoldBackground,
      appBar: AppBar(
        title: Text(
          tr(LocaleKeys.home_title),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.language, color: StyleRepo.black),
            tooltip: 'Language',
            onPressed: () async {
              final current = context.locale;
              final newLocale = current.languageCode == 'ar'
                  ? const Locale('en')
                  : const Locale('ar');
              await context.setLocale(newLocale);
              Get.updateLocale(newLocale);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PomodoroCard(controller: controller),
            const Gap(32),
            Row(
              children: [
                const Icon(Icons.task_alt, color: StyleRepo.primary, size: 20),
                const Gap(8),
                Text(
                  tr(LocaleKeys.tasks),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: StyleRepo.black,
                  ),
                ),
              ],
            ),
            const Gap(16),
            TaskList(controller: controller),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(Pages.addTask.value),
        backgroundColor: StyleRepo.primary,
        foregroundColor: StyleRepo.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add),
      ),
    );
  }
}
