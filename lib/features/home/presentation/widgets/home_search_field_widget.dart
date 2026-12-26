import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class HomeSearchFieldWidget extends StatelessWidget {
  const HomeSearchFieldWidget({super.key, this.onChanged});

  final void Function(String value)? onChanged;

  @override
  Widget build(BuildContext context) {
    final border = UnderlineInputBorder(
      borderSide: BorderSide(color: AppColors.rule),
    );

    return TextField(
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      style: AppText.body.copyWith(fontSize: 15.sp),
      cursorColor: AppColors.ink,
      decoration: InputDecoration(
        hintText: AppStrings.search,
        prefixIcon: Icon(Icons.search, size: 20.sp, color: AppColors.inkSoft),
        prefixIconConstraints: BoxConstraints(minWidth: 30.w, minHeight: 0),
        isDense: true,
        contentPadding: EdgeInsets.symmetric(vertical: 10.h),
        border: border,
        enabledBorder: border,
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.ink, width: 1.6),
        ),
      ),
    );
  }
}
