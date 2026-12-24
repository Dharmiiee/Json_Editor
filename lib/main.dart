import 'dart:convert';
import 'dart:io';
import 'package:flutter_localizations/flutter_localizations.dart' as fl;
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'l10n/generated/app_localizations.dart';
import 'models/json_document.dart';
import 'providers/locale_provider.dart';
import 'screens/editor_screen.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/open_json_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/tree_view_screen.dart';
import 'screens/validate_screen.dart';
import 'services/localization_service.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const JsonEditorApp());
}

class JsonEditorApp extends StatefulWidget {
  const JsonEditorApp({super.key});

  @override
  State<JsonEditorApp> createState() => _JsonEditorAppState();
}

class _JsonEditorAppState extends State<JsonEditorApp> {
  static const String _firstTimeKey = 'has_shown_hello_world_v1';
  static const String _recentFilesKey = 'recent_json_files_v1';
  static const String _onboardingCompletedKey = 'has_completed_onboarding_v1';
  static const String _themeModeKey = 'theme_mode_v1';
  static const String _editorFontSizeKey = 'editor_font_size_v1';
  static const String _editorIndentSizeKey = 'editor_indent_size_v1';
  static const String _editorShowLineNumbersKey = 'editor_show_line_numbers_v1';
  static const String _editorWordWrapKey = 'editor_word_wrap_v1';

  final LocaleProvider _localeProvider = LocaleProvider();
  ThemeMode _themeMode = ThemeMode.light;
  EditorSettings _editorSettings = const EditorSettings();
  final List<JsonDocument> _files = JsonDocument.sampleFiles();
  bool _hasShownHelloWorld = false;
  bool _showSplash = true;
  bool _stateLoaded = false;
  bool _hasCompletedOnboarding = false;

  @override
  void initState() {
    super.initState();
    _loadPersistedState();
  }

  @override
  void dispose() {
    _localeProvider.dispose();
    super.dispose();
  }

  Future<void> _loadPersistedState() async {
    try {
      await _localeProvider.loadSavedLocale();
      final prefs = await SharedPreferences.getInstance();
      if (!mounted) return;
      final rawFiles = prefs.getString(_recentFilesKey);
      List<JsonDocument>? loaded;
      if (rawFiles != null && rawFiles.isNotEmpty) {
        try {
          final decoded = jsonDecode(rawFiles) as List<dynamic>;
          loaded = decoded
              .whereType<Map<String, dynamic>>()
              .map(
                (m) => JsonDocument(
                  id: (m['id'] ?? '').toString(),
                  name: (m['name'] ?? 'untitled.json').toString(),
                  content: (m['content'] ?? '{}').toString(),
                  updated: (m['updated'] ?? 'Recently').toString(),
                  filePath: m['filePath']?.toString(),
                ),
              )
              .where((d) => d.id.isNotEmpty)
              .toList();
        } catch (_) {
          loaded = null;
        }
      }
      final completed = prefs.getBool(_onboardingCompletedKey) ?? false;
      final savedTheme = prefs.getString(_themeModeKey);
      ThemeMode loadedTheme = ThemeMode.light;
      if (savedTheme != null) {
        for (final mode in ThemeMode.values) {
          if (mode.name == savedTheme) {
            loadedTheme = mode;
            break;
          }
        }
      }
      final loadedSettings = EditorSettings(
        fontSize: prefs.getDouble(_editorFontSizeKey) ?? 13.5,
        indentSize: prefs.getInt(_editorIndentSizeKey) ?? 2,
        showLineNumbers: prefs.getBool(_editorShowLineNumbersKey) ?? true,
        wordWrap: prefs.getBool(_editorWordWrapKey) ?? true,
      );
      setState(() {
        _hasShownHelloWorld = prefs.getBool(_firstTimeKey) ?? false;
        _hasCompletedOnboarding = completed;
        _themeMode = loadedTheme;
        _editorSettings = loadedSettings;
        if (loaded != null && loaded.isNotEmpty) {
          _files
            ..clear()
            ..addAll(loaded);
        }
      });
    } finally {
      if (mounted) {
        setState(() => _stateLoaded = true);
      }
    }
  }

  Future<void> _persistFiles() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      _files
          .map(
            (d) => {
              'id': d.id,
              'name': d.name,
              'content': d.content,
              'updated': d.updated,
              if (d.filePath != null) 'filePath': d.filePath,
            },
          )
          .toList(),
    );
    await prefs.setString(_recentFilesKey, encoded);
  }

  Future<String?> _writeToAppStorage(JsonDocument doc) async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final jsonDir = Directory('${dir.path}/json_files');
      if (!await jsonDir.exists()) {
        await jsonDir.create(recursive: true);
      }
      final file = File('${jsonDir.path}/${doc.id}.json');
      await file.writeAsString(doc.content, flush: true);
      return file.path;
    } catch (_) {
      return null;
    }
  }

  Future<void> _markHelloWorldShown() async {
    _hasShownHelloWorld = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_firstTimeKey, true);
  }

  Future<void> _completeOnboarding() async {
    if (mounted) {
      setState(() => _hasCompletedOnboarding = true);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingCompletedKey, true);
  }

  Future<void> _persistThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeModeKey, mode.name);
  }

  Future<void> _persistEditorSettings(EditorSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_editorFontSizeKey, settings.fontSize);
    await prefs.setInt(_editorIndentSizeKey, settings.indentSize);
    await prefs.setBool(_editorShowLineNumbersKey, settings.showLineNumbers);
    await prefs.setBool(_editorWordWrapKey, settings.wordWrap);
  }

  void _saveDocument(JsonDocument doc) {
    setState(() {
      final idx = _files.indexWhere((f) => f.id == doc.id);
      if (idx >= 0) {
        _files.removeAt(idx);
      }
      _files.insert(0, doc);
    });
    _persistFiles();
    _writeToAppStorage(doc).then((path) {
      if (path != null && doc.filePath != path) {
        doc.filePath = path;
        _persistFiles();
      }
    });
  }

  void _renameDocument(String id, String newName) {
    setState(() {
      final idx = _files.indexWhere((f) => f.id == id);
      if (idx >= 0) {
        final existing = _files[idx];
        _files[idx] = JsonDocument(
          id: existing.id,
          name: newName,
          content: existing.content,
          updated: 'Renamed just now',
        );
      }
    });
    _persistFiles();
  }

  void _deleteDocument(String id) {
    final idx = _files.indexWhere((f) => f.id == id);
    final filePath = idx >= 0 ? _files[idx].filePath : null;
    setState(() {
      _files.removeWhere((f) => f.id == id);
    });
    _persistFiles();
    if (filePath != null) {
      try {
        final file = File(filePath);
        if (file.existsSync()) {
          file.deleteSync();
        }
      } catch (_) {}
    }
  }

  void _createNewDocument(BuildContext context, String fileName) {
    final now = DateTime.now().millisecondsSinceEpoch;
    final doc = JsonDocument(
      id: 'doc_$now',
      name: fileName,
      content: JsonDocument.helloWorldExample,
      updated: 'Created just now',
    );
    _saveDocument(doc);
    _openEditor(context, doc);
  }

  void _openExternalDocument(BuildContext context, JsonDocument doc) {
    _saveDocument(doc);
    _openEditor(context, doc);
  }

  JsonDocument? get _activeDocument => _files.isNotEmpty ? _files.first : null;

  void _openTreeView(BuildContext context) {
    final doc = _activeDocument;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TreeViewScreen(
          document: doc,
          onOpenEditor: () {
            Navigator.pop(context);
            _openEditor(context, doc);
          },
        ),
      ),
    );
  }

  void _openValidate(BuildContext context) {
    final doc = _activeDocument;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ValidateScreen(
          document: doc,
          onOpenEditor: () {
            Navigator.pop(context);
            _openEditor(context, doc);
          },
        ),
      ),
    );
  }

  void _openEditor(BuildContext context, JsonDocument? doc) {
    final isFirstTime = doc == null && !_hasShownHelloWorld;
    if (isFirstTime) {
      _markHelloWorldShown();
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditorScreen(
          document: doc,
          editorSettings: _editorSettings,
          onSaveDocument: _saveDocument,
          onDeleteDocument: _deleteDocument,
          isFirstTime: isFirstTime,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LocaleScope(
      provider: _localeProvider,
      child: ListenableBuilder(
        listenable: _localeProvider,
        builder: (context, _) {
          return MaterialApp(
            onGenerateTitle: (ctx) => AppLocalizations.of(ctx).appTitle,
            debugShowCheckedModeBanner: false,
            locale: _localeProvider.locale,
            supportedLocales: LocalizationService.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              fl.GlobalMaterialLocalizations.delegate,
              fl.GlobalWidgetsLocalizations.delegate,
              fl.GlobalCupertinoLocalizations.delegate,
            ],
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: _themeMode,
            home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        transitionBuilder: (child, animation) {
          return FadeTransition(opacity: animation, child: child);
        },
        child: _showSplash
            ? SplashScreen(
                key: const ValueKey('splash'),
                isReady: _stateLoaded,
                onFinished: () {
                  if (mounted) setState(() => _showSplash = false);
                },
              )
            : !_hasCompletedOnboarding
                ? OnboardingScreen(
                    key: const ValueKey('onboarding'),
                    onComplete: _completeOnboarding,
                  )
                : Builder(
                    key: const ValueKey('home'),
                    builder: (ctx) => HomeScreen(
                      files: _files,
                      onCreateFile: (fileName) =>
                          _createNewDocument(ctx, fileName),
                      onSelectFile: (doc) => _openEditor(ctx, doc),
                      onOpenExternalFile: (doc) =>
                          _openExternalDocument(ctx, doc),
                      onOpenTreeView: () => _openTreeView(ctx),
                      onOpenValidate: () => _openValidate(ctx),
                      onOpenBrowse: () {
                        Navigator.push(
                          ctx,
                          MaterialPageRoute(
                            builder: (_) => OpenJsonScreen(
                              files: _files,
                              onSelectFile: (doc) {
                                Navigator.pop(ctx);
                                _openEditor(ctx, doc);
                              },
                              onRenameFile: _renameDocument,
                              onDeleteFile: _deleteDocument,
                            ),
                          ),
                        );
                      },
                      onOpenSettings: () {
                        Navigator.push(
                          ctx,
                          MaterialPageRoute(
                            builder: (_) => SettingsScreen(
                              themeMode: _themeMode,
                              onChanged: (mode) {
                                setState(() => _themeMode = mode);
                                _persistThemeMode(mode);
                              },
                              editorSettings: _editorSettings,
                              onEditorSettingsChanged: (s) {
                                setState(() => _editorSettings = s);
                                _persistEditorSettings(s);
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
          ),
        );
      },
    ),
  );
  }
}
