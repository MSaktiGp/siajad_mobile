import 'dart:async';
import 'dart:developer';

import 'package:auto_route/annotations.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/db_helper.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/focus/presentation/widgets/timer_session_dialog.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';

@RoutePage()
class TimerPage extends StatefulWidget {
  const TimerPage({super.key});


  @override
  State<TimerPage> createState() => _TimerPageState();
}

class _TimerPageState extends State<TimerPage> {
  // Pomodoro settings
  final int workDuration = 25 * 60;
  final int shortBreakDuration = 5 * 60;
  final int longBreakDuration = 15 * 60;
  final int sessionsBeforeLongBreak = 4;

  late int totalSeconds;
  late int remainingSeconds;
  Timer? timer;
  bool isRunning = false;
  bool isBreak = false;
  int completedWorkSessions = 0;

  final FirebaseFirestore db = FirebaseFirestore.instance;
  final String _userId = DbHelper.auth.currentUser!.uid;

  @override
  void initState() {
    super.initState();
    _startWorkSession();
  }

  void _startWorkSession() {
    setState(() {
      isBreak = false;
      totalSeconds = workDuration;
      remainingSeconds = totalSeconds;
    });
  }

  void _startBreakSession() {
    setState(() {
      isBreak = true;
      totalSeconds = completedWorkSessions % sessionsBeforeLongBreak == 0
          ? longBreakDuration
          : shortBreakDuration;
      remainingSeconds = totalSeconds;
    });
  }

  void toggleTimer() {
    setState(() {
      if (isRunning) {
        timer?.cancel();
        isRunning = false;
      } else {
        isRunning = true;
        timer = Timer.periodic(const Duration(seconds: 1), (t) {
          setState(() {
            if (remainingSeconds > 0) {
              remainingSeconds--;
            } else {
              t.cancel();
              isRunning = false;
              _handleSessionEnd();
            }
          });
        });
      }
    });
  }

  Future<void> _handleSessionEnd() async {
    if (!isBreak) {
      // Work session finished
      completedWorkSessions++;
      await _saveFocusTime(workDuration);
      _showSessionDialog(isBreak: true);
    } else {
      // Break session finished
      _showSessionDialog(isBreak: false);
    }
  }

  Future<void> _saveFocusTime(int seconds) async {
    try {
      final now = DateTime.now();
      final dayKey =
          '${_userId}_${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
      final docRef = db.
      collection(DbHelper.users)
          .doc(_userId)
          .collection(DbHelper.sessions)
          .doc(dayKey);

      final doc = await docRef.get();
      if (doc.exists) {
        // Increment focusedSeconds
        await docRef.update({
          'focusedSeconds': FieldValue.increment(seconds),
        });
      } else {
        // Create new doc
        await docRef.set({
          'uid': _userId,
          'date': Timestamp.fromDate(DateTime(now.year, now.month, now.day)),
          'focusedSeconds': seconds,
        });
      }
    } catch (e) {
      log('Failed to save focus time: $e');
    }
  }

  void _showSessionDialog({required bool isBreak}) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => TimerSessionDialog(isBreak: isBreak),
    );

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).pop();
      if (isBreak) {
        _startBreakSession();
      } else {
        _startWorkSession();
      }
      toggleTimer(); // auto start next session
    });
  }

  void resetTimer() {
    setState(() {
      timer?.cancel();
      isRunning = false;
      remainingSeconds = totalSeconds;
    });
  }

  String formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = 1 - (remainingSeconds / totalSeconds);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.focus),
        foregroundColor: ColorValues.white,
        backgroundColor: ColorValues.primary70,
        titleTextStyle: GoogleFonts.poppins(
          color: ColorValues.white,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
      backgroundColor: ColorValues.primary70,
      body: Padding(
        padding:
        const EdgeInsets.symmetric(vertical: Styles.xlPadding, horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: Styles.xxxlSpacing,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                double size = constraints.maxWidth;
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: size,
                      child: CustomPaint(
                        painter: CircleProgressPainter(progress: progress),
                      ),
                    ),
                    Container(
                      width: size - 24,
                      height: size - 24,
                      decoration: BoxDecoration(
                        color: ColorValues.white.withAlpha(16),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          formatTime(remainingSeconds),
                          style: context.textTheme.displayMedium?.copyWith(
                            fontSize: 44,
                            color: ColorValues.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: Styles.xlSpacing),
            Text(
              isBreak ? context.l10n.timerBreakDialog : context.l10n.timerWorkDialog,
              style: context.textTheme.titleMedium?.copyWith(
                color: ColorValues.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: Styles.xlSpacing),
            Row(
              spacing: Styles.lgSpacing,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (!isBreak)
                _buildCircleButton(
                  icon: Icons.rotate_left_rounded,
                  onTap: resetTimer,
                ),
                _buildCircleButton(
                  icon: isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  onTap: toggleTimer,
                ),
              ],
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _buildCircleButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: ColorValues.white,
          shape: BoxShape.circle,
          border: Border.all(width: 4, color: ColorValues.primary50),
        ),
        child: Icon(
          icon,
          color: ColorValues.primary50,
          size: 24,
        ),
      ),
    );
  }
}

class CircleProgressPainter extends CustomPainter {
  CircleProgressPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final bgPaint = Paint()
      ..color = Colors.white.withAlpha(16)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawCircle(center, radius, bgPaint);

    final progressPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -90 * 3.14159 / 180,
      progress * 2 * 3.14159,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(CircleProgressPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
