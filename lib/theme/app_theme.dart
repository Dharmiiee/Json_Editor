import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors extends ThemeExtension<AppColors> {
  final Color canvas;
  final Color surface;
  final Color editorBg;
  final Color ink;
  final Color inkMuted;
  final Color inkDim;
  final Color border;
  final Color borderStrong;
  final Color accent;
  final Color accentSoft;
  final Color accentInk;
  final Color accentBorder;
  final Color heroStart;
  final Color heroEnd;
  final Color heroBorder;
  final Color heroSub;
  final Color codePillBg;
  final Color lineActive;
  final Color lineError;
  final Color valid;
  final Color validCode;
  final Color boolCode;
  final Color warn;
  final Color error;

  const AppColors({
    required this.canvas,
    required this.surface,
    required this.editorBg,
    required this.ink,
    required this.inkMuted,
    required this.inkDim,
    required this.border,
    required this.borderStrong,
    required this.accent,
    required this.accentSoft,
    required this.accentInk,
    required this.accentBorder,
    required this.heroStart,
    required this.heroEnd,
    required this.heroBorder,
    required this.heroSub,
    required this.codePillBg,
    required this.lineActive,
    required this.lineError,
    required this.valid,
    required this.validCode,
    required this.boolCode,
    required this.warn,
    required this.error,
  });

  static const dark = AppColors(
    canvas: Color(0xFF10121A),
    surface: Color(0xFF181B26),
    editorBg: Color(0xFF131620),
    ink: Color(0xFFF4F6FB),
    inkMuted: Color(0xFF9AA1B4),
    inkDim: Color(0xFF6E768E),
    border: Color(0xFF282D3E),
    borderStrong: Color(0xFF363D54),
    accent: Color(0xFF635BDB),
    accentSoft: Color(0xFF252344),
    accentInk: Color(0xFFC5C1FF),
    accentBorder: Color(0xFF635BDB),
    heroStart: Color(0xFF1D1B38),
    heroEnd: Color(0xFF19243A),
    heroBorder: Color(0xFF35335E),
    heroSub: Color(0xFFB4BCD3),
    codePillBg: Color(0xB3101320),
    lineActive: Color(0xFF1F2338),
    lineError: Color(0xFF36212B),
    valid: Color(0xFF6DE9A2),
    validCode: Color(0xFF8BE4B2),
    boolCode: Color(0xFFF6A9DB),
    warn: Color(0xFFF6BE62),
    error: Color(0xFFFF9299),
  );

  static const light = AppColors(
    canvas: Color(0xFFF7F8FC),
    surface: Color(0xFFFFFFFF),
    editorBg: Color(0xFFF1F3FA),
    ink: Color(0xFF202438),
    inkMuted: Color(0xFF85899A),
    inkDim: Color(0xFF6D7286),
    border: Color(0xFFE6E9F2),
    borderStrong: Color(0xFFD5DAE8),
    accent: Color(0xFF635BDB),
    accentSoft: Color(0xFFE9E7FF),
    accentInk: Color(0xFF534AC9),
    accentBorder: Color(0xFF635BDB),
    heroStart: Color(0xFFE9E7FF),
    heroEnd: Color(0xFFE7F0FF),
    heroBorder: Color(0xFFDCD9FF),
    heroSub: Color(0xFF5A5F78),
    codePillBg: Color(0xB8FFFFFF),
    lineActive: Color(0xFFECEAFF),
    lineError: Color(0xFFFDE8EC),
    valid: Color(0xFF136D46),
    validCode: Color(0xFF136D46),
    boolCode: Color(0xFF9D174D),
    warn: Color(0xFF8B5304),
    error: Color(0xFFA32135),
  );

  @override
  AppColors copyWith({Color? canvas}) => this;

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) => this;
}

class AppTheme {
  static ThemeData dark() {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.dark.canvas,
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      extensions: const [AppColors.dark],
    );
  }

  static ThemeData light() {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.light.canvas,
      textTheme: GoogleFonts.interTextTheme(ThemeData.light().textTheme),
      extensions: const [AppColors.light],
    );
  }

  static TextStyle mono({
    double size = 13.5,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double? height,
  }) {
    return GoogleFonts.jetBrainsMono(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
    );
  }
}

extension AppColorsX on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
