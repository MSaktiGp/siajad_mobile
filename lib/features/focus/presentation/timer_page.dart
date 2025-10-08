import 'dart:async';

import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';

@RoutePage()
class TimerPage extends StatefulWidget {
  const TimerPage({super.key});

  @override
  State<TimerPage> createState() => _TimerPageState();
}

class _TimerPageState extends State<TimerPage> {
  int totalSeconds = 25 * 60; // 25 minutes
  int remainingSeconds = 25 * 60;
  Timer? timer;
  bool isRunning = false;

  void toggleTimer() {
    setState(() {
      if (isRunning) {
        timer?.cancel();
        isRunning = false;
      } else {
        isRunning = true;
        timer = Timer.periodic(const Duration(seconds: 1), (timer) {
          setState(() {
            if (remainingSeconds > 0) {
              remainingSeconds--;
            } else {
              timer.cancel();
              isRunning = false;
            }
          });
        });
      }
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
    int minutes = seconds ~/ 60;
    int secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double progress = 1 - (remainingSeconds / totalSeconds);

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
        padding: const EdgeInsets.symmetric(vertical: Styles.xlPadding, horizontal: 40),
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
                              color: ColorValues.white
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: resetTimer,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: ColorValues.white,
                      shape: BoxShape.circle,
                      border: Border.all(width: 4, color: ColorValues.primary50)
                    ),
                    child: const Icon(
                      Icons.rotate_left_rounded,
                      color: ColorValues.primary50,
                      size: 24,
                    ),
                  ),
                ),

                GestureDetector(
                  onTap: toggleTimer,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: ColorValues.white,
                      shape: BoxShape.circle,
                      border: Border.all(width: 4, color: ColorValues.primary50)
                    ),
                    child: Icon(
                      isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded,
                      color: ColorValues.primary50,
                      size: 24,
                    ),
                  ),
                ),

                GestureDetector(
                  onTap: () {},
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: ColorValues.white,
                      shape: BoxShape.circle,
                      border: Border.all(width: 4, color: ColorValues.primary50)
                    ),
                    child: const Icon(
                      Icons.alarm_rounded,
                      color: ColorValues.primary50,
                      size: 24,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 60),
          ],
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

    // Background circle
    final bgPaint = Paint()
      ..color = Colors.white.withAlpha(16)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawCircle(center, radius, bgPaint);

    // Progress circle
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
