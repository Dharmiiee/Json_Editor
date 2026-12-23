import 'dart:convert';
import 'dart:io';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/json_document.dart';
import 'screens/editor_screen.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/open_json_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/splash_screen.dart';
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

  Future<void> _loadPersistedState() async {
    try {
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
      setState(() {
        _hasShownHelloWorld = prefs.getBool(_firstTimeKey) ?? false;
        _hasCompletedOnboarding = completed;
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
    return MaterialApp(
      title: 'JSON Editor',
      debugShowCheckedModeBanner: false,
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
                              onChanged: (mode) =>
                                  setState(() => _themeMode = mode),
                              editorSettings: _editorSettings,
                              onEditorSettingsChanged: (s) =>
                                  setState(() => _editorSettings = s),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
      ),
    );
  }
}
