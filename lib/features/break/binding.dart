import 'package:get/get.dart';
import 'controller.dart';

class BreakPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BreakPageController>(() => BreakPageController());
  }
}
