import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// The question that comes before the session ends. It answers with true when
/// the user picks Log out, and with false (or nothing, if they tap outside)
/// otherwise.
class LogoutConfirmDialog extends StatelessWidget {
  const LogoutConfirmDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(AppStrings.logOutTitle),
      content: const Text(AppStrings.logOutMessage),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text(AppStrings.cancel),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: ElevatedButton.styleFrom(
            minimumSize: Size(0, 44.h),
            padding: EdgeInsets.symmetric(horizontal: 22.w),
          ),
          child: const Text(AppStrings.logOut),
        ),
      ],
    );
  }
}
