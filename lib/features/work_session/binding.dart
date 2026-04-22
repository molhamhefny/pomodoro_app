import 'package:get/get.dart';
import 'controller.dart';

class WorkSessionPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WorkSessionPageController>(() => WorkSessionPageController());
  }
}
