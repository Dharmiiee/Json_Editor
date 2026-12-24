import 'package:flutter/widgets.dart';

class AppLanguage {
  final String code;
  final Locale locale;
  final String nativeName;
  final String englishName;
  final String flag;
  final bool isRtl;

  const AppLanguage({
    required this.code,
    required this.locale,
    required this.nativeName,
    required this.englishName,
    required this.flag,
    this.isRtl = false,
  });
}

class LocalizationService {
  LocalizationService._();

  static const String prefsKey = 'app_language_v1';

  static const List<AppLanguage> supportedLanguages = [
    AppLanguage(
      code: 'en',
      locale: Locale('en'),
      nativeName: 'English',
      englishName: 'English',
      flag: '🇺🇸',
    ),
    AppLanguage(
      code: 'es',
      locale: Locale('es'),
      nativeName: 'Español',
      englishName: 'Spanish',
      flag: '🇪🇸',
    ),
    AppLanguage(
      code: 'fr',
      locale: Locale('fr'),
      nativeName: 'Français',
      englishName: 'French',
      flag: '🇫🇷',
    ),
    AppLanguage(
      code: 'de',
      locale: Locale('de'),
      nativeName: 'Deutsch',
      englishName: 'German',
      flag: '🇩🇪',
    ),
    AppLanguage(
      code: 'pt',
      locale: Locale('pt'),
      nativeName: 'Português',
      englishName: 'Portuguese',
      flag: '🇵🇹',
    ),
    AppLanguage(
      code: 'it',
      locale: Locale('it'),
      nativeName: 'Italiano',
      englishName: 'Italian',
      flag: '🇮🇹',
    ),
    AppLanguage(
      code: 'ja',
      locale: Locale('ja'),
      nativeName: '日本語',
      englishName: 'Japanese',
      flag: '🇯🇵',
    ),
    AppLanguage(
      code: 'ko',
      locale: Locale('ko'),
      nativeName: '한국어',
      englishName: 'Korean',
      flag: '🇰🇷',
    ),
    AppLanguage(
      code: 'zh',
      locale: Locale('zh'),
      nativeName: '简体中文',
      englishName: 'Chinese (Simplified)',
      flag: '🇨🇳',
    ),
    AppLanguage(
      code: 'zh_TW',
      locale: Locale('zh', 'TW'),
      nativeName: '繁體中文',
      englishName: 'Chinese (Traditional)',
      flag: '🇹🇼',
    ),
    AppLanguage(
      code: 'ar',
      locale: Locale('ar'),
      nativeName: 'العربية',
      englishName: 'Arabic',
      flag: '🇸🇦',
      isRtl: true,
    ),
    AppLanguage(
      code: 'ru',
      locale: Locale('ru'),
      nativeName: 'Русский',
      englishName: 'Russian',
      flag: '🇷🇺',
    ),
    AppLanguage(
      code: 'tr',
      locale: Locale('tr'),
      nativeName: 'Türkçe',
      englishName: 'Turkish',
      flag: '🇹🇷',
    ),
    AppLanguage(
      code: 'id',
      locale: Locale('id'),
      nativeName: 'Bahasa Indonesia',
      englishName: 'Indonesian',
      flag: '🇮🇩',
    ),
    AppLanguage(
      code: 'bn',
      locale: Locale('bn'),
      nativeName: 'বাংলা',
      englishName: 'Bengali',
      flag: '🇧🇩',
    ),
    AppLanguage(
      code: 'ur',
      locale: Locale('ur'),
      nativeName: 'اردو',
      englishName: 'Urdu',
      flag: '🇵🇰',
      isRtl: true,
    ),
  ];

  static List<Locale> get supportedLocales =>
      supportedLanguages.map((l) => l.locale).toList(growable: false);

  static AppLanguage fromCode(String? code) {
    if (code == null || code.isEmpty) return supportedLanguages.first;
    final normalized = code.trim();
    for (final lang in supportedLanguages) {
      if (lang.code.toLowerCase() == normalized.toLowerCase() ||
          lang.englishName.toLowerCase() == normalized.toLowerCase() ||
          lang.nativeName.toLowerCase() == normalized.toLowerCase()) {
        return lang;
      }
    }
    if (normalized.toLowerCase() == 'chinese') {
      return supportedLanguages.firstWhere((l) => l.code == 'zh');
    }
    return supportedLanguages.first;
  }

  static bool isRtl(Locale locale) {
    return locale.languageCode == 'ar' || locale.languageCode == 'ur';
  }
}
