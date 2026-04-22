import 'package:get/get.dart';
import 'controller.dart';
import 'models/nav.dart';

class TaskDetailsBinding extends Bindings {
  @override
  void dependencies() {
    assert(Get.arguments is TaskDetailsNav);
    Get.put(TaskDetailsController(Get.arguments as TaskDetailsNav));
  }
}
