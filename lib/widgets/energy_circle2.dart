import 'package:flutter/material.dart';
import 'package:scube_task_app/core/constants/app_colors.dart';

class EnergyCircle2 extends CustomPainter {
  final Color backgroundColor;
  final String valueText;   // 🔹 main value
  final String unitText;    // 🔹 unit text
  final double progress;   // 🔹 arc progress (0.0 - 1.0)

  EnergyCircle2({
    required this.backgroundColor,
    required this.valueText,
    required this.unitText,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 22;

    const strokeWidth = 16.0;
    const totalSweep = 4.4;

    /// progress অনুযায়ী blue sweep
    final blueSweep = totalSweep * progress.clamp(0.0, 1.0);

    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final bluePaint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xff4E91FD),
          Color(0xff4E91FD),
        ],
      ).createShader(
        Rect.fromCircle(center: center, radius: radius),
      )
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const startAngle = 2.5;

    /// background arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      totalSweep,
      false,
      backgroundPaint,
    );

    /// progress arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      blueSweep,
      false,
      bluePaint,
    );

    /// 🔹 main text
    final mainTextPainter = TextPainter(
      text: TextSpan(
        text: valueText,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: AppColors.textColor,
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    )..layout();

    /// 🔹 unit text
    final subTextPainter = TextPainter(
      text: TextSpan(
        text: unitText,
        style: const TextStyle(
          fontSize: 14,
          color: AppColors.textColor,
          fontWeight: FontWeight.w500,
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    )..layout();

    final mainTextOffset = Offset(
      center.dx - mainTextPainter.width / 2,
      center.dy - mainTextPainter.height,
    );

    final subTextOffset = Offset(
      center.dx - subTextPainter.width / 2,
      center.dy + 4,
    );

    mainTextPainter.paint(canvas, mainTextOffset);
    subTextPainter.paint(canvas, subTextOffset);
  }

  @override
  bool shouldRepaint(covariant EnergyCircle2 oldDelegate) {
    return oldDelegate.valueText != valueText ||
        oldDelegate.unitText != unitText ||
        oldDelegate.progress != progress ||
        oldDelegate.backgroundColor != backgroundColor;
  }
}

