import 'package:material_ui/material_ui.dart';

/// The app is built on a paper-and-ink palette: a warm sheet, near-black ink,
/// and one marking red that is only ever used for things that need attention
/// (the last minute of the timer, a wrong answer, a field error).
class AppColors {
  AppColors._();

  static const Color paper = Color(0xFFF6F2E9);
  static const Color paperRaised = Color(0xFFFFFDF7);
  static const Color paperTint = Color(0xFFEDE6D6);
  static const Color ink = Color(0xFF171614);
  static const Color inkSoft = Color(0xFF6B655B);
  static const Color inkFaint = Color(0xFFA79F90);
  static const Color rule = Color(0xFFD9D2C2);
  static const Color ruleSoft = Color(0xFFE7E1D2);

  static const Color accent = Color(0xFFC24631);
  static const Color accentTint = Color(0xFFF7E3DD);
  static const Color correct = Color(0xFF2C6B4F);
  static const Color correctTint = Color(0xFFE2ECE4);
  static const Color wrong = Color(0xFFC24631);
  static const Color wrongTint = Color(0xFFF7E3DD);

  // Dark equivalents, used by AppTheme.dark.
  static const Color paperNight = Color(0xFF121311);
  static const Color paperRaisedNight = Color(0xFF1C1D1A);
  static const Color paperTintNight = Color(0xFF272822);
  static const Color inkNight = Color(0xFFF3EFE6);
  static const Color inkSoftNight = Color(0xFFB3AC9E);
  static const Color ruleNight = Color(0xFF35362F);

  // Legacy names kept so the rest of the codebase keeps compiling while the
  // screens are migrated to the tokens above.
  static const Color primary = ink;
  static const Color primaryLight = paperTint;
  static const Color background = paper;
  static const Color black = ink;
  static const Color grey = inkSoft;
  static const Color error = wrong;
  static const Color blue = ink;
  static const Color lightGrey = rule;
  static const Color lightBlue = paperTint;
  static const Color white = paperRaised;
  static const Color correctBackground = correctTint;
  static const Color wrongBackground = wrongTint;
}
