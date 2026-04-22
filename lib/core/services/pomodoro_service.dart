import 'dart:async';
import 'package:get/get.dart';

enum PomodoroPhase { idle, work, shortBreak, longBreak }

class PomodoroService extends GetxService {
  static int workSeconds = 1 * 60;
  static int shortBreakSeconds = 1 * 60;
  static int longBreakSeconds = 30 * 60;
  static int cyclesBeforeLongBreak = 4;
 
  final Rx<PomodoroPhase> phase = PomodoroPhase.idle.obs;
  final RxInt remainingSeconds = 0.obs;
  final RxInt completedCycles = 0.obs;
  Timer? _timer;

  int get currentCycle => (completedCycles.value % cyclesBeforeLongBreak) + 1;

  void start() {
    if (phase.value != PomodoroPhase.idle) return;
    phase.value = PomodoroPhase.work;
    remainingSeconds.value = workSeconds;
    _startTicker();
    Get.toNamed('/workSession');
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
    phase.value = PomodoroPhase.idle;
    remainingSeconds.value = workSeconds;
    Get.until(
      (route) => route.settings.name == '/' || route.settings.name == '/home',
    );
  }

  void endBreak() {
    _timer?.cancel();
    _timer = null;
    phase.value = PomodoroPhase.work;
    remainingSeconds.value = workSeconds;
    _startTicker();
    Get.offNamed('/workSession');
  }

  void resetCycles() {
    completedCycles.value = 0;
  }

  void _startTicker() {
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      if (remainingSeconds.value <= 0) {
        _onPhaseComplete();
        return;
      }
      remainingSeconds.value--;
    });
  }

  void _onPhaseComplete() {
    _timer?.cancel();
    if (phase.value == PomodoroPhase.work) {
      completedCycles.value++;
      final needLongBreak = completedCycles.value % cyclesBeforeLongBreak == 0;
      if (needLongBreak) {
        phase.value = PomodoroPhase.longBreak;
        remainingSeconds.value = longBreakSeconds;
      } else {
        phase.value = PomodoroPhase.shortBreak;
        remainingSeconds.value = shortBreakSeconds;
      }
      _startTicker();
      Get.offNamed('/breakScreen');
    } else {
      phase.value = PomodoroPhase.work;
      remainingSeconds.value = workSeconds;
      _startTicker();
      Get.offNamed('/workSession');
    }
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
