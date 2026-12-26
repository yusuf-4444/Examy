import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class NextAndPreviousQuestionWidget extends StatelessWidget {
  const NextAndPreviousQuestionWidget({
    super.key,
    this.onPrevious,
    this.onNext,
    required this.isFirst,
    required this.isLast,
    required this.canGoNext,
  });

  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final bool isFirst;
  final bool isLast;
  final bool canGoNext;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (!isFirst) ...[
          Expanded(
            child: OutlinedButton(
              onPressed: onPrevious,
              child: const Text(AppStrings.back),
            ),
          ),
          Gap(12.w),
        ],
        Expanded(
          flex: isFirst ? 1 : 2,
          child: ElevatedButton(
            onPressed: canGoNext ? onNext : null,
            child: Text(isLast ? AppStrings.submit : AppStrings.next),
          ),
        ),
      ],
    );
  }
}
