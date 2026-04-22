import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:easy_localization/easy_localization.dart';
import 'core/style/style.dart';
import 'core/routes/routes.dart';
import 'core/services/storage/task_storage_service.dart';
import 'core/services/pomodoro_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await EasyLocalization.ensureInitialized();

  Get.put(TaskStorageService(), permanent: true);
  Get.put(PomodoroService(), permanent: true);

  runApp(
    EasyLocalization(
      supportedLocales:  [Locale('ar'), Locale('en')],
      path: 'assets/translations',
      fallbackLocale:  Locale('ar'),
      child:  MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
   const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Pomodoro',
      theme: AppStyle.lightTheme,
      getPages: AppRouting.pages,
      initialRoute: AppRouting.initialRoute,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
    );
  }
}
