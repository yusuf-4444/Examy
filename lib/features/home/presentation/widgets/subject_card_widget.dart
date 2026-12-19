import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/features/home/domain/entities/subject_entity.dart';
import 'package:examy_app/features/home/presentation/screens/home_screen.dart';
import 'package:examy_app/features/home/presentation/widgets/subject_icon_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class SubjectCardWidget extends StatelessWidget {
  const SubjectCardWidget({
    super.key,
    required this.subject,
    required this.onTap,
  });

  final SubjectEntity subject;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: AppColors.lightBlue,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10.r),
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Row(
            children: [
              SubjectIconWidget(icon: subject.icon),
              Gap(12.w),
              Expanded(child: Text(subject.name, style: textTheme.labelMedium)),
            ],
          ),
        ),
      ),
    );
  }
}
