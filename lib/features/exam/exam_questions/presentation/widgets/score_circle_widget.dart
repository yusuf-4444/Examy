import 'dart:math' as math;

import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// A marking dial: the track is the paper rule, the ink arc is what the student
/// earned, and the red dot is the pen resting where the mark ends.
class ScoreCircleWidget extends StatelessWidget {
  const ScoreCircleWidget({super.key, required this.percentage});

  final double percentage;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 138.r,
      height: 138.r,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CustomPaint(painter: _DialPainter(percentage: percentage)),
          ),
          Text(
            '${percentage.round()}%',
            style: AppText.displayMedium.copyWith(fontSize: 32.sp),
          ),
        ],
      ),
    );
  }
}

class _DialPainter extends CustomPainter {
  _DialPainter({required this.percentage});

  final double percentage;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 8.0;
    final rect = Rect.fromCircle(
      center: size.center(Offset.zero),
      radius: (size.width - stroke) / 2,
    );

    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = AppColors.ruleSoft;

    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = AppColors.ink;

    final sweep = (percentage.clamp(0, 100) / 100) * 2 * math.pi;

    canvas.drawArc(rect, 0, 2 * math.pi, false, track);
    if (sweep > 0) {
      canvas.drawArc(rect, -math.pi / 2, sweep, false, arc);

      final dot = Offset(
        rect.center.dx + rect.width / 2 * math.cos(sweep - math.pi / 2),
        rect.center.dy + rect.width / 2 * math.sin(sweep - math.pi / 2),
      );
      canvas.drawCircle(dot, stroke / 2, Paint()..color = AppColors.accent);
    }
  }

  @override
  bool shouldRepaint(_DialPainter oldDelegate) =>
      oldDelegate.percentage != percentage;
}
