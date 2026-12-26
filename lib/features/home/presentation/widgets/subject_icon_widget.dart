import 'package:examy_app/core/theme/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SubjectIconWidget extends StatelessWidget {
  const SubjectIconWidget({super.key, required this.icon, this.size = 44});

  final String icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    final side = size.w;
    return ClipRRect(
      borderRadius: BorderRadius.circular(6.r),
      child: SizedBox(
        width: side,
        height: side,
        child: icon.isEmpty
            ? _fallback()
            : Image.network(
                icon,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => _fallback(),
              ),
      ),
    );
  }

  Widget _fallback() {
    return ColoredBox(
      color: AppColors.paperTint,
      child: Icon(
        Icons.menu_book_outlined,
        size: size.sp / 2.2,
        color: AppColors.ink,
      ),
    );
  }
}
