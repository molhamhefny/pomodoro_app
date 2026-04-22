import 'package:get/get.dart';
import 'controller.dart';

class AddTaskPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddTaskPageController>(() => AddTaskPageController());
  }
}
