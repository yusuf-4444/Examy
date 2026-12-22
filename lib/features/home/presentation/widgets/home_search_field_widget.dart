import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class HomeSearchFieldWidget extends StatelessWidget {
  const HomeSearchFieldWidget({super.key, this.onChanged});

  final void Function(String value)? onChanged;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide.none,
    );
    return TextField(
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: AppStrings.search,
        prefixIcon: Icon(Icons.search),
        filled: true,
        fillColor: AppColors.lightBlue,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        border: border,
        enabledBorder: border,
        focusedBorder: border,
      ),
    );
  }
}
