import 'package:get/get.dart';
import '../../features/home/index.dart';
import '../../features/home/binding.dart';
import '../../features/add_task/index.dart';
import '../../features/add_task/binding.dart';
import '../../features/work_session/index.dart';
import '../../features/work_session/binding.dart';
import '../../features/break/index.dart';
import '../../features/break/binding.dart';
import '../../features/task_details/index.dart';
import '../../features/task_details/binding.dart';
import '../../features/edit_task/index.dart';
import '../../features/edit_task/binding.dart';

enum Pages {
  home,
  addTask,
  workSession,
  breakScreen,
  taskDetails,
  editTask;

  String get value => '/$name';

  GetPage get getPage => switch (this) {
    Pages.home => GetPage(
      name: value,
      page: () =>  HomePage(),
      binding: HomePageBinding(),
    ),
    Pages.addTask => GetPage(
      name: value,
      page: () =>  AddTaskPage(),
      binding: AddTaskPageBinding(),
    ),
    Pages.workSession => GetPage(
      name: value,
      page: () =>  WorkSessionPage(),
      binding: WorkSessionPageBinding(),
    ),
    Pages.breakScreen => GetPage(
      name: value,
      page: () =>  BreakPage(),
      binding: BreakPageBinding(),
    ),
    Pages.taskDetails => GetPage(
      name: value,
      page: () =>  TaskDetailsPage(),
      binding: TaskDetailsBinding(),
    ),
    Pages.editTask => GetPage(
      name: value,
      page: () =>  EditTaskPage(),
      binding: EditTaskBinding(),
    ),
  };
}

class AppRouting {
  AppRouting._();

  static  String initialRoute = '/';

  static List<GetPage> get pages => [
    GetPage(
      name: '/',
      page: () =>  HomePage(),
      binding: HomePageBinding(),
    ),
    ...Pages.values.map((p) => p.getPage),
  ];
}
