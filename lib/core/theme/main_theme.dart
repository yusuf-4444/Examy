import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light => _build(
    brightness: Brightness.light,
    paper: AppColors.paper,
    raised: AppColors.paperRaised,
    tint: AppColors.paperTint,
    ink: AppColors.ink,
    inkSoft: AppColors.inkSoft,
    inkFaint: AppColors.inkFaint,
    rule: AppColors.rule,
    ruleSoft: AppColors.ruleSoft,
  );

  static ThemeData get dark => _build(
    brightness: Brightness.dark,
    paper: AppColors.paperNight,
    raised: AppColors.paperRaisedNight,
    tint: AppColors.paperTintNight,
    ink: AppColors.inkNight,
    inkSoft: AppColors.inkSoftNight,
    inkFaint: AppColors.inkFaint,
    rule: AppColors.ruleNight,
    ruleSoft: AppColors.ruleNight,
  );

  static ThemeData _build({
    required Brightness brightness,
    required Color paper,
    required Color raised,
    required Color tint,
    required Color ink,
    required Color inkSoft,
    required Color inkFaint,
    required Color rule,
    required Color ruleSoft,
  }) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: AppFonts.text,
    );

    final colorScheme = base.colorScheme.copyWith(
      primary: ink,
      onPrimary: paper,
      primaryContainer: tint,
      onPrimaryContainer: ink,
      secondary: AppColors.accent,
      onSecondary: paper,
      surface: raised,
      onSurface: ink,
      surfaceContainerHighest: tint,
      onSurfaceVariant: inkSoft,
      outline: rule,
      outlineVariant: ruleSoft,
      error: AppColors.wrong,
      onError: paper,
      shadow: Colors.transparent,
    );

    final textTheme = TextTheme(
      displayLarge: AppText.displayLarge.copyWith(color: ink),
      displayMedium: AppText.displayMedium.copyWith(color: ink),
      displaySmall: AppText.headline.copyWith(color: ink),
      headlineLarge: AppText.headline.copyWith(color: ink),
      headlineMedium: AppText.headline.copyWith(fontSize: 24.sp, color: ink),
      headlineSmall: AppText.title.copyWith(color: ink),
      titleLarge: AppText.title.copyWith(color: ink),
      titleMedium: AppText.body.copyWith(
        fontSize: 15.sp,
        fontWeight: FontWeight.w600,
        color: ink,
      ),
      titleSmall: AppText.small.copyWith(
        fontWeight: FontWeight.w600,
        color: ink,
      ),
      bodyLarge: AppText.body.copyWith(color: ink),
      bodyMedium: AppText.small.copyWith(color: inkSoft),
      bodySmall: AppText.small.copyWith(fontSize: 12.sp, color: inkFaint),
      labelLarge: AppText.button.copyWith(color: ink),
      labelMedium: AppText.small.copyWith(
        fontWeight: FontWeight.w500,
        color: ink,
      ),
      labelSmall: AppText.label.copyWith(color: inkSoft),
    );

    final fieldLabel = TextStyle(
      fontFamily: AppFonts.text,
      fontSize: 11.sp,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.9,
      color: inkSoft,
    );

    UnderlineInputBorder underline(Color color, [double width = 1]) =>
        UnderlineInputBorder(
          borderSide: BorderSide(color: color, width: width),
        );

    return base.copyWith(
      scaffoldBackgroundColor: paper,
      canvasColor: paper,
      colorScheme: colorScheme,
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      splashFactory: InkSparkle.splashFactory,
      visualDensity: VisualDensity.standard,
      appBarTheme: AppBarTheme(
        backgroundColor: paper,
        surfaceTintColor: Colors.transparent,
        foregroundColor: ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: 20.w,
        iconTheme: IconThemeData(color: ink, size: 20.sp),
        actionsIconTheme: IconThemeData(color: ink, size: 20.sp),
        titleTextStyle: AppText.title.copyWith(fontSize: 19.sp, color: ink),
        systemOverlayStyle: brightness == Brightness.light
            ? SystemUiOverlayStyle.dark
            : SystemUiOverlayStyle.light,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: ink,
        selectionColor: AppColors.accentTint,
        selectionHandleColor: ink,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: false,
        isDense: false,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: EdgeInsets.only(top: 26.h, bottom: 10.h),
        labelStyle: fieldLabel,
        floatingLabelStyle: fieldLabel.copyWith(color: inkSoft),
        hintStyle: TextStyle(
          fontFamily: AppFonts.text,
          fontSize: 15.sp,
          fontWeight: FontWeight.w400,
          color: inkFaint,
        ),
        errorStyle: TextStyle(
          fontFamily: AppFonts.text,
          fontSize: 12.sp,
          height: 1.3,
          color: AppColors.wrong,
        ),
        helperStyle: TextStyle(fontSize: 12.sp, color: inkSoft),
        suffixIconColor: inkSoft,
        prefixIconColor: inkSoft,
        border: underline(rule),
        enabledBorder: underline(rule),
        disabledBorder: underline(ruleSoft),
        focusedBorder: underline(ink, 1.6),
        errorBorder: underline(AppColors.wrong),
        focusedErrorBorder: underline(AppColors.wrong, 1.6),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: ink,
          foregroundColor: paper,
          disabledBackgroundColor: rule,
          disabledForegroundColor: inkFaint,
          minimumSize: Size.fromHeight(52.h),
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
          textStyle: AppText.button,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ink,
          backgroundColor: Colors.transparent,
          minimumSize: Size.fromHeight(52.h),
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          side: BorderSide(color: ink, width: 1.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
          textStyle: AppText.button.copyWith(color: ink),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: ink,
          textStyle: AppText.body.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 14.sp,
          ),
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
      ),
      iconTheme: IconThemeData(color: ink, size: 22.sp),
      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (_) =>
            Icon(Icons.arrow_back, size: 20.sp, color: ink),
      ),
      dividerTheme: DividerThemeData(color: rule, thickness: 1, space: 1),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: raised,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: BorderSide(color: ruleSoft),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
        side: BorderSide(color: rule, width: 1.4),
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? ink : null,
        ),
        checkColor: WidgetStatePropertyAll(paper),
        visualDensity: VisualDensity.compact,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: paper,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 62.h,
        indicatorColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            size: 21.sp,
            color: states.contains(WidgetState.selected) ? ink : inkFaint,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontFamily: AppFonts.text,
            fontSize: 11.sp,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w600
                : FontWeight.w500,
            letterSpacing: 0.3,
            color: states.contains(WidgetState.selected) ? ink : inkFaint,
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: ink,
        contentTextStyle: AppText.body.copyWith(color: paper, fontSize: 14.sp),
        actionTextColor: AppColors.accent,
        behavior: SnackBarBehavior.floating,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: raised,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14.r),
          side: BorderSide(color: ruleSoft),
        ),
        titleTextStyle: AppText.title.copyWith(fontSize: 21.sp, color: ink),
        contentTextStyle: AppText.body.copyWith(color: inkSoft),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: ink,
        linearTrackColor: ruleSoft,
        circularTrackColor: ruleSoft,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: ink,
        foregroundColor: paper,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: ink,
        textColor: ink,
        contentPadding: EdgeInsets.symmetric(horizontal: 20.w),
      ),
    );
  }
}
