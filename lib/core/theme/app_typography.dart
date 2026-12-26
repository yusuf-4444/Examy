import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Two families carry the whole app: Newsreader for anything that reads like a
/// printed exam paper (titles, question text, the score), and IBM Plex Sans for
/// the interface itself. Plex Mono is only used for numbers that move.
class AppFonts {
  AppFonts._();

  static const String display = 'Newsreader';
  static const String text = 'PlexSans';
  static const String mono = 'PlexMono';
}

class AppText {
  AppText._();

  static TextStyle get displayLarge => TextStyle(
    fontFamily: AppFonts.display,
    fontSize: 46.sp,
    fontWeight: FontWeight.w600,
    height: 1.05,
    letterSpacing: -0.6,
    color: AppColors.ink,
  );

  static TextStyle get displayMedium => TextStyle(
    fontFamily: AppFonts.display,
    fontSize: 34.sp,
    fontWeight: FontWeight.w600,
    height: 1.1,
    letterSpacing: -0.4,
    color: AppColors.ink,
  );

  static TextStyle get headline => TextStyle(
    fontFamily: AppFonts.display,
    fontSize: 27.sp,
    fontWeight: FontWeight.w600,
    height: 1.18,
    letterSpacing: -0.2,
    color: AppColors.ink,
  );

  static TextStyle get title => TextStyle(
    fontFamily: AppFonts.display,
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    height: 1.25,
    color: AppColors.ink,
  );

  static TextStyle get question => TextStyle(
    fontFamily: AppFonts.display,
    fontSize: 19.sp,
    fontWeight: FontWeight.w400,
    height: 1.45,
    color: AppColors.ink,
  );

  static TextStyle get body => TextStyle(
    fontFamily: AppFonts.text,
    fontSize: 15.sp,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.ink,
  );

  static TextStyle get bodyMuted => body.copyWith(color: AppColors.inkSoft);

  static TextStyle get small => TextStyle(
    fontFamily: AppFonts.text,
    fontSize: 13.sp,
    fontWeight: FontWeight.w400,
    height: 1.45,
    color: AppColors.inkSoft,
  );

  static TextStyle get label => TextStyle(
    fontFamily: AppFonts.text,
    fontSize: 11.sp,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: 1.1,
    color: AppColors.inkSoft,
  );

  static TextStyle get button => TextStyle(
    fontFamily: AppFonts.text,
    fontSize: 15.sp,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: 0.1,
    color: AppColors.paperRaised,
  );

  static TextStyle get mono => TextStyle(
    fontFamily: AppFonts.mono,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: 0.4,
    color: AppColors.ink,
  );

  static TextStyle get monoSmall => mono.copyWith(
    fontSize: 11.sp,
    letterSpacing: 0.8,
    color: AppColors.inkSoft,
  );
}
