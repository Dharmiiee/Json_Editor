import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/json_document.dart';
import 'screens/editor_screen.dart';
import 'screens/home_screen.dart';
import 'screens/open_json_screen.dart';
import 'screens/settings_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const JsonEditorApp());
}

class JsonEditorApp extends StatefulWidget {
  const JsonEditorApp({super.key});

  @override
  State<JsonEditorApp> createState() => _JsonEditorAppState();
}

class _JsonEditorAppState extends State<JsonEditorApp> {
  static const String _firstTimeKey = 'has_shown_hello_world_v1';

  ThemeMode _themeMode = ThemeMode.light;
  EditorSettings _editorSettings = const EditorSettings();
  final List<JsonDocument> _files = JsonDocument.sampleFiles();
  bool _hasShownHelloWorld = false;

  @override
  void initState() {
    super.initState();
    _loadFirstTimeFlag();
  }

  Future<void> _loadFirstTimeFlag() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _hasShownHelloWorld = prefs.getBool(_firstTimeKey) ?? false;
    });
  }

  Future<void> _markHelloWorldShown() async {
    _hasShownHelloWorld = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_firstTimeKey, true);
  }

  void _saveDocument(JsonDocument doc) {
    setState(() {
      final idx = _files.indexWhere((f) => f.id == doc.id);
      if (idx >= 0) {
        _files[idx] = doc;
      } else {
        _files.insert(0, doc);
      }
    });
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
      home: Builder(
        builder: (ctx) => HomeScreen(
          files: _files,
          onNewFile: () => _openEditor(ctx, null),
          onSelectFile: (doc) => _openEditor(ctx, doc),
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
                  onChanged: (mode) => setState(() => _themeMode = mode),
                  editorSettings: _editorSettings,
                  onEditorSettingsChanged: (s) => setState(() => _editorSettings = s),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
