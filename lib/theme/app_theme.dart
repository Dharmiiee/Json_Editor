import 'package:material_ui/material_ui.dart';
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
    canvas: Color(0xFF12141B),
    surface: Color(0xFF1B1E28),
    editorBg: Color(0xFF171A23),
    ink: Color(0xFFF3F4F8),
    inkMuted: Color(0xFF9EA3B3),
    inkDim: Color(0xFF6B7080),
    border: Color(0xFF2B2F3C),
    borderStrong: Color(0xFF393E4E),
    accent: Color(0xFF8B7FF2),
    accentSoft: Color(0xFF26233D),
    accentInk: Color(0xFFB3AAFF),
    accentBorder: Color(0xFF8B7FF2),
    heroStart: Color(0xFF1B1E28),
    heroEnd: Color(0xFF1B1E28),
    heroBorder: Color(0xFF2B2F3C),
    heroSub: Color(0xFF9EA3B3),
    codePillBg: Color(0xFF232734),
    lineActive: Color(0xFF242838),
    lineError: Color(0xFF321E23),
    valid: Color(0xFF56C98C),
    validCode: Color(0xFF6CE0A2),
    boolCode: Color(0xFFE7A2D6),
    warn: Color(0xFFF0BC65),
    error: Color(0xFFFF7676),
  );

  static const light = AppColors(
    canvas: Color(0xFFF7F7FA),
    surface: Color(0xFFFFFFFF),
    editorBg: Color(0xFFFAFBFD),
    ink: Color(0xFF20212A),
    inkMuted: Color(0xFF92929D),
    inkDim: Color(0xFFB0B0BA),
    border: Color(0xFFE7E7EE),
    borderStrong: Color(0xFFD8D9E4),
    accent: Color(0xFF7567E8),
    accentSoft: Color(0xFFECEAFF),
    accentInk: Color(0xFF5B4CD1),
    accentBorder: Color(0xFFB9B1F7),
    heroStart: Color(0xFFECEAFF),
    heroEnd: Color(0xFFE2EEFF),
    heroBorder: Color(0xFFDAD6FC),
    heroSub: Color(0xFF5F6478),
    codePillBg: Color(0xCFFFFFFF),
    lineActive: Color(0xFFF0EEFF),
    lineError: Color(0xFFFDECEF),
    valid: Color(0xFF1C7C54),
    validCode: Color(0xFF1B7A50),
    boolCode: Color(0xFFA0326E),
    warn: Color(0xFF99600D),
    error: Color(0xFFB4233C),
  );

  @override
  AppColors copyWith({Color? canvas}) => this;

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) => this;
}

class AppTheme {
  static const List<String> _iosFontFallback = [
    'SF Pro Text',
    'SF Pro Display',
    '.SF UI Text',
    '.SF UI Display',
  ];

  static ThemeData dark() {
    final interFamily = GoogleFonts.inter().fontFamily;
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.dark.canvas,
      fontFamily: interFamily,
      fontFamilyFallback: _iosFontFallback,
      colorScheme: ColorScheme.dark(
        primary: AppColors.dark.accent,
        surface: AppColors.dark.surface,
        onSurface: AppColors.dark.ink,
      ),
      textTheme: ThemeData.dark().textTheme.apply(
            fontFamily: interFamily,
            fontFamilyFallback: _iosFontFallback,
            bodyColor: AppColors.dark.ink,
            displayColor: AppColors.dark.ink,
          ),
      extensions: const [AppColors.dark],
    );
  }

  static ThemeData light() {
    final interFamily = GoogleFonts.inter().fontFamily;
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.light.canvas,
      fontFamily: interFamily,
      fontFamilyFallback: _iosFontFallback,
      colorScheme: ColorScheme.light(
        primary: AppColors.light.accent,
        surface: AppColors.light.surface,
        onSurface: AppColors.light.ink,
      ),
      textTheme: ThemeData.light().textTheme.apply(
            fontFamily: interFamily,
            fontFamilyFallback: _iosFontFallback,
            bodyColor: AppColors.light.ink,
            displayColor: AppColors.light.ink,
          ),
      extensions: const [AppColors.light],
    );
  }

  static TextStyle mono({
    double size = 13.5,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.jetBrainsMono(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }
}

extension AppColorsX on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
