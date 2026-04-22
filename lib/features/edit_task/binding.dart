import 'package:get/get.dart';
import 'controller.dart';
import 'models/nav.dart';

class EditTaskBinding extends Bindings {
  @override
  void dependencies() {
    assert(Get.arguments is EditTaskNav);
    Get.put(EditTaskController(Get.arguments as EditTaskNav));
  }
}
