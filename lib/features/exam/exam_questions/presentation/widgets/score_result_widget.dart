import 'package:examy_app/core/theme/app_typography.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ScoreResultWidget extends StatelessWidget {
  const ScoreResultWidget({
    super.key,
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: Text(label.toUpperCase(), style: AppText.label)),
        Text(
          value.toString().padLeft(2, '0'),
          style: AppText.mono.copyWith(fontSize: 18.sp, color: color),
        ),
      ],
    );
  }
}
