import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';
import '../widgets/liquid_glass.dart';

class EditorSettings {
  final double fontSize;
  final int indentSize;
  final bool showLineNumbers;
  final bool wordWrap;

  const EditorSettings({
    this.fontSize = 13.5,
    this.indentSize = 2,
    this.showLineNumbers = true,
    this.wordWrap = true,
  });

  EditorSettings copyWith({
    double? fontSize,
    int? indentSize,
    bool? showLineNumbers,
    bool? wordWrap,
  }) {
    return EditorSettings(
      fontSize: fontSize ?? this.fontSize,
      indentSize: indentSize ?? this.indentSize,
      showLineNumbers: showLineNumbers ?? this.showLineNumbers,
      wordWrap: wordWrap ?? this.wordWrap,
    );
  }
}

class SettingsScreen extends StatefulWidget {
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onChanged;
  final EditorSettings editorSettings;
  final ValueChanged<EditorSettings> onEditorSettingsChanged;

  const SettingsScreen({
    super.key,
    required this.themeMode,
    required this.onChanged,
    required this.editorSettings,
    required this.onEditorSettingsChanged,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const String _languageKey = 'app_language_v1';
  static const String _appName = 'JSON Editor';
  static const String _appVersion = '1.0.0';
  static const String _supportEmail = 'support@jsoneditor.app';

  String _selectedLanguage = 'English';

  static const List<String> _languages = [
    'English',
    'Spanish',
    'French',
    'German',
    'Hindi',
    'Japanese',
    'Chinese',
  ];

  @override
  void initState() {
    super.initState();
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    final saved = prefs.getString(_languageKey);
    if (saved != null && saved.isNotEmpty) {
      setState(() => _selectedLanguage = saved);
    }
  }

  Future<void> _saveLanguage(String language) async {
    setState(() => _selectedLanguage = language);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, language);
  }

  void _openAppearance() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AppearanceSettingsScreen(
          themeMode: widget.themeMode,
          onChanged: widget.onChanged,
          editorSettings: widget.editorSettings,
          onEditorSettingsChanged: widget.onEditorSettingsChanged,
        ),
      ),
    );
  }

  void _showSnackBar(String message) {
    final c = context.colors;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: c.ink)),
        backgroundColor: c.surface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: c.border),
        ),
      ),
    );
  }

  void _showLanguageSheet() {
    final c = context.colors;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: c.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Text(
                    'Select Language',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: c.ink,
                    ),
                  ),
                ),
                Divider(color: c.border, height: 1),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: _languages.length,
                    itemBuilder: (_, index) {
                      final lang = _languages[index];
                      final isSelected = lang == _selectedLanguage;
                      return ListTile(
                        title: Text(
                          lang,
                          style: TextStyle(
                            color: c.ink,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                          ),
                        ),
                        trailing: isSelected
                            ? Icon(Icons.check_rounded, color: c.accent)
                            : null,
                        onTap: () {
                          _saveLanguage(lang);
                          Navigator.pop(sheetCtx);
                          _showSnackBar('Language set to $lang');
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showSubscriptionSheet() {
    final c = context.colors;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: c.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: c.accentSoft,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.workspace_premium_rounded,
                        color: c.accentInk,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'JSON Editor PRO',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: c.ink,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Unlock all features',
                            style: TextStyle(fontSize: 13, color: c.inkMuted),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const _ProFeatureRow(text: 'Ad-free editing experience'),
                const _ProFeatureRow(text: 'Unlimited large JSON files'),
                const _ProFeatureRow(text: 'Advanced schema validation & tools'),
                const _ProFeatureRow(text: 'Priority support & future updates'),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: c.accent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(sheetCtx);
                      _showSnackBar('Subscriptions will be available soon.');
                    },
                    child: const Text(
                      'Upgrade to PRO',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showContactSheet() {
    final c = context.colors;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: c.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Contact Us',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: c.ink,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Have a question, bug report, or feature request? Reach out to our team.',
                  style: TextStyle(fontSize: 14, color: c.inkMuted, height: 1.4),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: c.canvas,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: c.border),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.email_outlined, color: c.ink, size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _supportEmail,
                          style: TextStyle(color: c.ink, fontSize: 14),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Clipboard.setData(const ClipboardData(text: _supportEmail));
                          Navigator.pop(sheetCtx);
                          _showSnackBar('Email copied to clipboard');
                        },
                        child: Text(
                          'Copy',
                          style: TextStyle(color: c.accentInk),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _shareApp() {
    const shareText = 'Check out $_appName — a fast, clean mobile JSON editor!';
    Clipboard.setData(const ClipboardData(text: shareText));
    _showSnackBar('Share link copied to clipboard');
  }

  void _showRateUsDialog() {
    final c = context.colors;
    int selectedStars = 5;
    showDialog<void>(
      context: context,
      builder: (dialogCtx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              backgroundColor: c.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: BorderSide(color: c.border),
              ),
              title: Text(
                'Rate $_appName',
                style: TextStyle(color: c.ink, fontWeight: FontWeight.w700),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Enjoying the app? Tap a star to rate your experience.',
                    style: TextStyle(color: c.inkMuted, fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      final star = index + 1;
                      return IconButton(
                        onPressed: () => setDialogState(() => selectedStars = star),
                        icon: Icon(
                          star <= selectedStars ? Icons.star_rounded : Icons.star_outline_rounded,
                          color: star <= selectedStars ? const Color(0xFFFFB800) : c.inkMuted,
                          size: 32,
                        ),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                      );
                    }),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogCtx),
                  child: Text('Cancel', style: TextStyle(color: c.inkMuted)),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogCtx);
                    _showSnackBar('Thanks for rating us $selectedStars/5!');
                  },
                  child: Text('Submit', style: TextStyle(color: c.accentInk)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showLegalSheet() {
    final c = context.colors;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: c.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Privacy Policy & Terms',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: c.ink,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Privacy Policy',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: c.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'All JSON files and preferences are stored locally on your device. $_appName does not upload or share your files with third parties.',
                  style: TextStyle(fontSize: 13.5, color: c.inkMuted, height: 1.45),
                ),
                const SizedBox(height: 14),
                Text(
                  'Terms and Conditions',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: c.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$_appName is provided "as is" without warranties of any kind. Always keep backups of critical data files.',
                  style: TextStyle(fontSize: 13.5, color: c.inkMuted, height: 1.45),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: TextButton(
                    onPressed: () => Navigator.pop(sheetCtx),
                    style: TextButton.styleFrom(
                      backgroundColor: c.canvas,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: c.border),
                      ),
                    ),
                    child: Text('Close', style: TextStyle(color: c.ink)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showAboutDialog() {
    final c = context.colors;
    showDialog<void>(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          backgroundColor: c.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: c.border),
          ),
          title: Row(
            children: [
              Icon(Icons.data_object_rounded, color: c.accent, size: 24),
              const SizedBox(width: 10),
              Text(
                _appName,
                style: TextStyle(color: c.ink, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          content: Text(
            'A clean, fast mobile JSON Editor with live syntax highlighting, validation, and customizable themes.\n\nVersion $_appVersion',
            style: TextStyle(color: c.inkMuted, fontSize: 14, height: 1.45),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx),
              child: Text('OK', style: TextStyle(color: c.accentInk)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final canPop = Navigator.canPop(context);
    return Scaffold(
      backgroundColor: c.canvas,
      body: Column(
        children: [
          CompactGlassHeader(
            leading: canPop
                ? LiquidGlassIconButton(
                    icon: Icons.chevron_left_rounded,
                    tooltip: 'Back',
                    onTap: () => Navigator.pop(context),
                  )
                : null,
            title: Text(
              'Settings',
              style: TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
                color: c.ink,
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              children: [
                _SettingsCard(
                  icon: Icons.palette_outlined,
                  title: 'Appearance',
                  onTap: _openAppearance,
                ),
                const SizedBox(height: 10),
                _SettingsCard(
                  icon: Icons.language_rounded,
                  title: 'Language',
                  onTap: _showLanguageSheet,
                ),
                const SizedBox(height: 10),
                _SettingsCard(
                  icon: Icons.workspace_premium_outlined,
                  title: 'Subscription / PRO',
                  subtitle: 'Unlock all features',
                  onTap: _showSubscriptionSheet,
                ),
                const SizedBox(height: 10),
                _SettingsCard(
                  icon: Icons.mail_outline_rounded,
                  title: 'Contact Us',
                  onTap: _showContactSheet,
                ),
                const SizedBox(height: 10),
                _SettingsCard(
                  icon: Icons.share_outlined,
                  title: 'Share App',
                  onTap: _shareApp,
                ),
                const SizedBox(height: 10),
                _SettingsCard(
                  icon: Icons.star_outline_rounded,
                  title: 'Rate Us',
                  onTap: _showRateUsDialog,
                ),
                const SizedBox(height: 10),
                _SettingsCard(
                  icon: Icons.description_outlined,
                  title: 'Privacy Policy & Terms and Conditions',
                  onTap: _showLegalSheet,
                ),
                const SizedBox(height: 10),
                _SettingsCard(
                  icon: Icons.info_outline_rounded,
                  title: 'About App',
                  onTap: _showAboutDialog,
                ),
                const SizedBox(height: 32),
                Center(
                  child: Text(
                    '$_appName v$_appVersion',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: c.inkMuted,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _SettingsCard({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Material(
      color: c.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          constraints: const BoxConstraints(minHeight: 58),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: c.border, width: 1),
          ),
          child: Row(
            children: [
              Icon(icon, color: c.ink, size: 22),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w500,
                        color: c.ink,
                        height: 1.25,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 3),
                      Text(
                        subtitle!,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: c.inkMuted,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.chevron_right_rounded,
                color: c.inkMuted,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProFeatureRow extends StatelessWidget {
  final String text;
  const _ProFeatureRow({required this.text});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(Icons.check_circle_rounded, color: c.accent, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(color: c.ink, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

/// Preserved existing Appearance & Editor Preferences screen.
class AppearanceSettingsScreen extends StatelessWidget {
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onChanged;
  final EditorSettings editorSettings;
  final ValueChanged<EditorSettings> onEditorSettingsChanged;

  const AppearanceSettingsScreen({
    super.key,
    required this.themeMode,
    required this.onChanged,
    required this.editorSettings,
    required this.onEditorSettingsChanged,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Scaffold(
      backgroundColor: c.canvas,
      body: Column(
        children: [
          CompactGlassHeader(
            leading: LiquidGlassIconButton(
              icon: Icons.chevron_left_rounded,
              tooltip: 'Back',
              onTap: () => Navigator.pop(context),
            ),
            title: Text(
              'Appearance',
              style: TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
                color: c.ink,
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              children: [
                Text(
                  'Appearance',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: c.ink,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Choose how JSON Editor looks on this device.',
                  style: TextStyle(fontSize: 14, color: c.inkMuted),
                ),
                const SizedBox(height: 17),
                Text('APP THEME', style: AppTheme.mono(size: 11, color: c.accentInk)),
                const SizedBox(height: 8),
                _ThemeOptionTile(
                  icon: Icons.smartphone,
                  title: 'System',
                  subtitle: 'Match your device appearance',
                  selected: themeMode == ThemeMode.system,
                  onTap: () => onChanged(ThemeMode.system),
                ),
                const SizedBox(height: 8),
                _ThemeOptionTile(
                  icon: Icons.dark_mode_outlined,
                  title: 'Dark',
                  subtitle: 'Low-glare editor and menus',
                  selected: themeMode == ThemeMode.dark,
                  onTap: () => onChanged(ThemeMode.dark),
                ),
                const SizedBox(height: 8),
                _ThemeOptionTile(
                  icon: Icons.light_mode_outlined,
                  title: 'Light',
                  subtitle: 'Bright canvas and high contrast',
                  selected: themeMode == ThemeMode.light,
                  onTap: () => onChanged(ThemeMode.light),
                ),
                const SizedBox(height: 20),
                Text('EDITOR PREFERENCES', style: AppTheme.mono(size: 11, color: c.accentInk)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: c.surface,
                    border: Border.all(color: c.border),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Font size', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: c.ink)),
                          Text('${editorSettings.fontSize.toInt()} px', style: AppTheme.mono(size: 12, color: c.accentInk)),
                        ],
                      ),
                      Slider(
                        value: editorSettings.fontSize,
                        min: 11,
                        max: 20,
                        divisions: 9,
                        activeColor: c.accent,
                        onChanged: (v) => onEditorSettingsChanged(editorSettings.copyWith(fontSize: v)),
                      ),
                      Divider(color: c.border),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Indentation', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: c.ink)),
                          SegmentedButton<int>(
                            segments: const [
                              ButtonSegment(value: 2, label: Text('2 spaces')),
                              ButtonSegment(value: 4, label: Text('4 spaces')),
                            ],
                            selected: {editorSettings.indentSize},
                            onSelectionChanged: (s) => onEditorSettingsChanged(editorSettings.copyWith(indentSize: s.first)),
                          ),
                        ],
                      ),
                      Divider(color: c.border),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text('Line numbers', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: c.ink)),
                        value: editorSettings.showLineNumbers,
                        activeThumbColor: c.accent,
                        onChanged: (v) => onEditorSettingsChanged(editorSettings.copyWith(showLineNumbers: v)),
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text('Word wrap', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: c.ink)),
                        value: editorSettings.wordWrap,
                        activeThumbColor: c.accent,
                        onChanged: (v) => onEditorSettingsChanged(editorSettings.copyWith(wordWrap: v)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 17),
                Container(
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: c.editorBg,
                    border: Border.all(color: c.border),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('EDITOR PREVIEW', style: AppTheme.mono(size: 11, color: c.accentInk)),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFF22263A),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('DARK', style: AppTheme.mono(size: 10, color: const Color(0xFFEEF0FF))),
                                  const SizedBox(height: 8),
                                  Text('{ "ok": true }', style: AppTheme.mono(size: 12, color: const Color(0xFF8BE4B2))),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 9),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: const Color(0xFFD8DFEA)),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('LIGHT', style: AppTheme.mono(size: 10, color: const Color(0xFF172033))),
                                  const SizedBox(height: 8),
                                  Text('{ "ok": true }', style: AppTheme.mono(size: 12, color: const Color(0xFF136D46))),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ThemeOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  const _ThemeOptionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        constraints: const BoxConstraints(minHeight: 65),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: selected ? c.accentSoft : c.surface,
          border: Border.all(color: selected ? c.accentBorder : c.border),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: selected ? c.accentInk : c.inkMuted),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: c.ink)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: TextStyle(fontSize: 12, color: c.inkMuted)),
                ],
              ),
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: selected ? c.accentInk : c.inkMuted),
              ),
              alignment: Alignment.center,
              child: selected
                  ? Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(color: c.accentInk, shape: BoxShape.circle),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
