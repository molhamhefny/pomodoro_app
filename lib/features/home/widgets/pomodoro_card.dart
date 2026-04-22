import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gap/gap.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../generated/locale_keys.g.dart';
import '../../../core/style/repo.dart';
import '../../../core/services/pomodoro_service.dart';
import '../controller.dart';

class PomodoroCard extends StatelessWidget {
  const PomodoroCard({super.key, required this.controller});

  final HomePageController controller;

  @override
  Widget build(BuildContext context) {
    final pomodoro = controller.pomodoro;

    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: StyleRepo.cardBackground,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: StyleRepo.black.withValues(alpha: 0.04),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Obx(() {
        final remaining = pomodoro.remainingSeconds.value;
        final phase = pomodoro.phase.value;
        final cycles = pomodoro.completedCycles.value;
        final isIdle = phase == PomodoroPhase.idle;

        final totalSeconds = phase == PomodoroPhase.work
            ? PomodoroService.workSeconds
            : (phase == PomodoroPhase.longBreak
                  ? PomodoroService.longBreakSeconds
                  : PomodoroService.shortBreakSeconds);

        final progress = isIdle
            ? 0.0
            : (totalSeconds - remaining) / totalSeconds;

        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    tr(LocaleKeys.pomodoro_timer),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: StyleRepo.black,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (cycles > 0) ...[
                  Gap(8),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: StyleRepo.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      tr(
                        LocaleKeys.completed_cycles,
                        args: [cycles.toString()],
                      ),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: StyleRepo.primary,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            Gap(32),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 180,
                  height: 180,
                  child: CircularProgressIndicator(
                    value: isIdle ? 1.0 : progress,
                    strokeWidth: 10,
                    backgroundColor: StyleRepo.greyLight,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      isIdle
                          ? StyleRepo.primary
                          : (phase == PomodoroPhase.work
                                ? StyleRepo.accent
                                : StyleRepo.breakAccent),
                    ),
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Column(
                  children: [
                    Text(
                      isIdle
                          ? _formatTime(PomodoroService.workSeconds)
                          : _formatTime(remaining),
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1,
                        color: StyleRepo.black,
                      ),
                    ),
                    Text(
                      isIdle
                          ? tr(LocaleKeys.ready_to_start)
                          : phase.name.toUpperCase(),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: StyleRepo.grey,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Gap(40),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: isIdle ? StyleRepo.primaryGradient : null,
                      borderRadius: BorderRadius.circular(16),
                      color: isIdle ? null : StyleRepo.greyLight,
                    ),
                    child: ElevatedButton(
                      onPressed: isIdle ? () => pomodoro.start() : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        foregroundColor: isIdle
                            ? StyleRepo.white
                            : StyleRepo.grey,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        tr(LocaleKeys.start),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
                if (!isIdle) ...[
                  Gap(16),
                  Expanded(
                    child: Container(
                      height: 56,
                      decoration: BoxDecoration(
                        color: Color(0xFFFEE2E2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ElevatedButton(
                        onPressed: () => pomodoro.stop(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          foregroundColor: Color(0xFFEF4444),
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          tr(LocaleKeys.stop),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            if (cycles > 0) ...[
              Gap(12),
              TextButton(
                onPressed: () => pomodoro.resetCycles(),
                style: TextButton.styleFrom(foregroundColor: StyleRepo.grey),
                child: Text(tr(LocaleKeys.reset_cycles)),
              ),
            ],
          ],
        );
      }),
    );
  }

  String _formatTime(int seconds) {
    final mins = seconds ~/ 60;
    final secs = seconds % 60;
    return '$mins:${secs.toString().padLeft(2, '0')}';
  }
}
