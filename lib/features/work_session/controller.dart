import 'package:get/get.dart';
import '../../core/services/pomodoro_service.dart';

class WorkSessionPageController extends GetxController {
  PomodoroService get pomodoro => Get.find<PomodoroService>();

  String formatTime(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }
}
