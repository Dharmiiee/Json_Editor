import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/localization_service.dart';

class LocaleProvider extends ChangeNotifier {
  AppLanguage _currentLanguage = LocalizationService.supportedLanguages.first;

  AppLanguage get currentLanguage => _currentLanguage;
  Locale get locale => _currentLanguage.locale;
  bool get isRtl => _currentLanguage.isRtl;

  Future<void> loadSavedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(LocalizationService.prefsKey);
    if (saved != null && saved.isNotEmpty) {
      _currentLanguage = LocalizationService.fromCode(saved);
      notifyListeners();
    }
  }

  Future<void> setLanguage(AppLanguage language) async {
    if (_currentLanguage.code == language.code) return;
    _currentLanguage = language;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(LocalizationService.prefsKey, language.code);
  }

  Future<void> setLanguageByCode(String code) async {
    await setLanguage(LocalizationService.fromCode(code));
  }
}

class LocaleScope extends InheritedNotifier<LocaleProvider> {
  const LocaleScope({
    super.key,
    required LocaleProvider provider,
    required super.child,
  }) : super(notifier: provider);

  static LocaleProvider of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LocaleScope>();
    assert(scope != null, 'No LocaleScope found in widget tree');
    return scope!.notifier!;
  }
}
