import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/features/home/domain/entities/subject_entity.dart';
import 'package:examy_app/features/home/presentation/widgets/subject_icon_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class SubjectCardWidget extends StatelessWidget {
  const SubjectCardWidget({
    super.key,
    required this.subject,
    required this.onTap,
    this.index,
  });

  final SubjectEntity subject;
  final void Function()? onTap;
  final int? index;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 14.h),
        child: Row(
          children: [
            if (index != null)
              SizedBox(
                width: 28.w,
                child: Text(
                  index!.toString().padLeft(2, '0'),
                  style: AppText.monoSmall.copyWith(fontSize: 11.sp),
                ),
              ),
            SubjectIconWidget(icon: subject.icon, size: 38),
            Gap(14.w),
            Expanded(
              child: Text(
                subject.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.body.copyWith(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Gap(8.w),
            Icon(Icons.arrow_forward, size: 16.sp, color: AppColors.inkFaint),
          ],
        ),
      ),
    );
  }
}
