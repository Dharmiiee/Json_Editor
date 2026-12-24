import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_theme.dart';
import '../widgets/json_editor_logo.dart';
import '../widgets/liquid_glass.dart';
import 'language_screen.dart';
import 'subscription_screen.dart';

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
  static const String _appStoreUrl =
      'https://play.google.com/store/apps/details?id=com.jsoneditor.app';
  static const MethodChannel _shareChannel =
      MethodChannel('com.jsoneditor.app/share');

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
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LanguageScreen(
          initialLanguage: _selectedLanguage,
          onChanged: _saveLanguage,
        ),
      ),
    );
  }

  void _showSubscriptionSheet() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SubscriptionScreen(),
      ),
    );
  }

  void _showContactSheet() {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);
    showDialog<void>(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          backgroundColor: c.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: c.border),
          ),
          title: Text(
            l10n.settingsContactUs,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: c.ink,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.settingsContactDesc,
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
                      child: SelectableText(
                        _supportEmail,
                        style: TextStyle(color: c.ink, fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx),
              child: Text(l10n.commonClose, style: TextStyle(color: c.inkMuted)),
            ),
            TextButton(
              onPressed: () {
                Clipboard.setData(const ClipboardData(text: _supportEmail));
                Navigator.pop(dialogCtx);
                _showSnackBar(l10n.settingsEmailCopied);
              },
              style: TextButton.styleFrom(
                backgroundColor: c.accent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: Text(
                l10n.settingsCopyEmail,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _shareApp() async {
    final l10n = AppLocalizations.of(context);
    const shareText =
        'Check out JSON Editor — a simple and powerful way to create, edit and explore JSON files.\n$_appStoreUrl';
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.42),
      builder: (sheetCtx) => _ShareDialog(
        shareUrl: _appStoreUrl,
        onSharePlatform: (platformName) async {
          Navigator.pop(sheetCtx);
          try {
            await _shareChannel.invokeMethod<void>('shareText', {
              'text': shareText,
              'subject': _appName,
            });
          } catch (_) {
            await Clipboard.setData(const ClipboardData(text: shareText));
            if (mounted) {
              _showSnackBar(l10n.settingsLinkCopied);
            }
          }
        },
        onCopyLink: () async {
          try {
            await Clipboard.setData(const ClipboardData(text: _appStoreUrl));
            if (mounted) {
              _showSnackBar(l10n.settingsLinkCopied);
            }
          } catch (_) {
            if (mounted) {
              _showSnackBar(l10n.settingsLinkCopyFailed);
            }
          }
        },
      ),
    );
  }

  void _showRateUsDialog() {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);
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
                l10n.settingsRateTitle(_appName),
                style: TextStyle(color: c.ink, fontWeight: FontWeight.w700),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.settingsRateDesc,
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
                  child: Text(l10n.commonCancel, style: TextStyle(color: c.inkMuted)),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogCtx);
                    _showSnackBar(l10n.settingsRateThanks(selectedStars));
                  },
                  child: Text(l10n.commonSubmit, style: TextStyle(color: c.accentInk)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showLegalSheet() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const _LegalScreen(appName: _appName),
      ),
    );
  }

  void _showAboutDialog() {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);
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
              const JsonEditorLogo(size: 40),
              const SizedBox(width: 10),
              Text(
                _appName,
                style: TextStyle(color: c.ink, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          content: Text(
            l10n.settingsAboutBody(_appVersion),
            style: TextStyle(color: c.inkMuted, fontSize: 14, height: 1.45),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx),
              child: Text(l10n.commonOk, style: TextStyle(color: c.accentInk)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);
    final canPop = Navigator.canPop(context);
    return Scaffold(
      backgroundColor: c.canvas,
      body: Column(
        children: [
          CompactGlassHeader(
            leading: canPop
                ? LiquidGlassIconButton(
                    icon: Icons.chevron_left_rounded,
                    tooltip: l10n.commonBack,
                    onTap: () => Navigator.pop(context),
                  )
                : null,
            title: Text(
              l10n.settingsTitle,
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
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
              children: [
                _SettingsCard(
                  icon: Icons.palette_outlined,
                  title: l10n.settingsAppearance,
                  onTap: _openAppearance,
                ),
                const SizedBox(height: 8),
                _SettingsCard(
                  icon: Icons.language_rounded,
                  title: l10n.settingsLanguage,
                  onTap: _showLanguageSheet,
                ),
                const SizedBox(height: 8),
                _SettingsCard(
                  icon: Icons.workspace_premium_outlined,
                  title: l10n.settingsSubscription,
                  subtitle: l10n.settingsSubscriptionSubtitle,
                  onTap: _showSubscriptionSheet,
                ),
                const SizedBox(height: 8),
                _SettingsCard(
                  icon: Icons.mail_outline_rounded,
                  title: l10n.settingsContactUs,
                  onTap: _showContactSheet,
                ),
                const SizedBox(height: 8),
                _SettingsCard(
                  icon: Icons.share_outlined,
                  title: l10n.settingsShareApp,
                  onTap: _shareApp,
                ),
                const SizedBox(height: 8),
                _SettingsCard(
                  icon: Icons.star_outline_rounded,
                  title: l10n.settingsRateUs,
                  onTap: _showRateUsDialog,
                ),
                const SizedBox(height: 8),
                _SettingsCard(
                  icon: Icons.description_outlined,
                  title: l10n.settingsLegal,
                  onTap: _showLegalSheet,
                ),
                const SizedBox(height: 8),
                _SettingsCard(
                  icon: Icons.info_outline_rounded,
                  title: l10n.settingsAboutApp,
                  onTap: _showAboutDialog,
                ),
                const SizedBox(height: 24),
                Center(
                  child: Text(
                    '$_appName v$_appVersion',
                    style: TextStyle(
                      fontSize: 12,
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
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          constraints: const BoxConstraints(minHeight: 50),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: c.border, width: 1),
          ),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: c.accentSoft,
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Icon(icon, color: c.accent, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w500,
                        color: c.ink,
                        height: 1.2,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: TextStyle(
                          fontSize: 12,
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
                size: 18,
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

/// Appearance & Editor Preferences screen.
class AppearanceSettingsScreen extends StatefulWidget {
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
  State<AppearanceSettingsScreen> createState() => _AppearanceSettingsScreenState();
}

class _AppearanceSettingsScreenState extends State<AppearanceSettingsScreen> {
  late ThemeMode _themeMode;
  late EditorSettings _editorSettings;

  @override
  void initState() {
    super.initState();
    _themeMode = widget.themeMode;
    _editorSettings = widget.editorSettings;
  }

  @override
  void didUpdateWidget(covariant AppearanceSettingsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.themeMode != widget.themeMode) {
      _themeMode = widget.themeMode;
    }
    if (oldWidget.editorSettings != widget.editorSettings) {
      _editorSettings = widget.editorSettings;
    }
  }

  void _updateTheme(ThemeMode mode) {
    setState(() => _themeMode = mode);
    widget.onChanged(mode);
  }

  void _updateEditorSettings(EditorSettings next) {
    setState(() => _editorSettings = next);
    widget.onEditorSettingsChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: c.canvas,
      body: Column(
        children: [
          CompactGlassHeader(
            leading: LiquidGlassIconButton(
              icon: Icons.chevron_left_rounded,
              tooltip: l10n.commonBack,
              onTap: () => Navigator.pop(context),
            ),
            title: Text(
              l10n.settingsAppearance,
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
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              children: [
                Text(
                  l10n.appearanceSubtitle,
                  style: TextStyle(fontSize: 13.5, color: c.inkMuted),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.appearanceThemeSection,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.6,
                    color: c.accentInk,
                  ),
                ),
                const SizedBox(height: 8),
                _ThemeOptionTile(
                  icon: Icons.smartphone_rounded,
                  title: l10n.appearanceSystem,
                  subtitle: l10n.appearanceSystemSubtitle,
                  selected: _themeMode == ThemeMode.system,
                  onTap: () => _updateTheme(ThemeMode.system),
                ),
                const SizedBox(height: 8),
                _ThemeOptionTile(
                  icon: Icons.dark_mode_outlined,
                  title: l10n.appearanceDark,
                  subtitle: l10n.appearanceDarkSubtitle,
                  selected: _themeMode == ThemeMode.dark,
                  onTap: () => _updateTheme(ThemeMode.dark),
                ),
                const SizedBox(height: 8),
                _ThemeOptionTile(
                  icon: Icons.light_mode_outlined,
                  title: l10n.appearanceLight,
                  subtitle: l10n.appearanceLightSubtitle,
                  selected: _themeMode == ThemeMode.light,
                  onTap: () => _updateTheme(ThemeMode.light),
                ),
                const SizedBox(height: 20),
                Text(
                  l10n.appearanceEditorSection,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.6,
                    color: c.accentInk,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: c.surface,
                    border: Border.all(color: c.border),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            l10n.appearanceFontSize,
                            style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w500, color: c.ink),
                          ),
                          Text(
                            '${_editorSettings.fontSize.toInt()} px',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.1,
                              color: c.accentInk,
                            ),
                          ),
                        ],
                      ),
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          activeTrackColor: c.accent,
                          inactiveTrackColor: c.border,
                          thumbColor: c.accent,
                          overlayColor: c.accentSoft,
                          trackHeight: 3,
                        ),
                        child: Slider(
                          value: _editorSettings.fontSize.clamp(11.0, 20.0),
                          min: 11,
                          max: 20,
                          divisions: 9,
                          onChanged: (v) => _updateEditorSettings(_editorSettings.copyWith(fontSize: v)),
                        ),
                      ),
                      Divider(color: c.border, height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            l10n.appearanceIndentation,
                            style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w500, color: c.ink),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _IndentOptionButton(
                                label: l10n.appearanceSpaces(2),
                                selected: _editorSettings.indentSize == 2,
                                onTap: () => _updateEditorSettings(_editorSettings.copyWith(indentSize: 2)),
                              ),
                              const SizedBox(width: 8),
                              _IndentOptionButton(
                                label: l10n.appearanceSpaces(4),
                                selected: _editorSettings.indentSize == 4,
                                onTap: () => _updateEditorSettings(_editorSettings.copyWith(indentSize: 4)),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Divider(color: c.border, height: 18),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        title: Text(
                          l10n.appearanceLineNumbers,
                          style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w500, color: c.ink),
                        ),
                        value: _editorSettings.showLineNumbers,
                        activeThumbColor: Colors.white,
                        activeTrackColor: c.accent,
                        inactiveThumbColor: c.inkMuted,
                        inactiveTrackColor: c.border,
                        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
                        onChanged: (v) => _updateEditorSettings(_editorSettings.copyWith(showLineNumbers: v)),
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        title: Text(
                          l10n.appearanceWordWrap,
                          style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w500, color: c.ink),
                        ),
                        value: _editorSettings.wordWrap,
                        activeThumbColor: Colors.white,
                        activeTrackColor: c.accent,
                        inactiveThumbColor: c.inkMuted,
                        inactiveTrackColor: c.border,
                        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
                        onChanged: (v) => _updateEditorSettings(_editorSettings.copyWith(wordWrap: v)),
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

class _IndentOptionButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _IndentOptionButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Material(
      color: selected ? c.accent : c.surface,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: selected ? c.accent : c.border,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selected) ...[
                const Icon(Icons.check_rounded, size: 14, color: Colors.white),
                const SizedBox(width: 4),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.white : c.inkMuted,
                ),
              ),
            ],
          ),
        ),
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
    return Material(
      color: selected ? c.accentSoft : c.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          constraints: const BoxConstraints(minHeight: 56),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(color: selected ? c.accentBorder : c.border),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Icon(icon, size: 20, color: selected ? c.accent : c.inkMuted),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: c.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 12, color: c.inkMuted),
                    ),
                  ],
                ),
              ),
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected ? c.accent : c.inkMuted,
                    width: selected ? 1.5 : 1,
                  ),
                ),
                alignment: Alignment.center,
                child: selected
                    ? Container(
                        width: 9,
                        height: 9,
                        decoration: BoxDecoration(
                          color: c.accent,
                          shape: BoxShape.circle,
                        ),
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LegalScreen extends StatelessWidget {
  final String appName;

  const _LegalScreen({required this.appName});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: c.canvas,
      body: GlassBackdrop(
        child: Column(
          children: [
            GlassBar(
              bottomBorder: true,
              child: SafeArea(
                bottom: false,
                child: SizedBox(
                  height: 54,
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back_ios_new_rounded,
                            size: 19, color: c.ink),
                        onPressed: () => Navigator.pop(context),
                      ),
                      Expanded(
                        child: Text(
                          l10n.legalTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.3,
                            color: c.ink,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 32),
                children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: c.surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: c.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.legalPrivacyTitle,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: c.ink,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.legalPrivacyBody(appName),
                          style: TextStyle(
                            fontSize: 13.5,
                            color: c.inkMuted,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: c.surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: c.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.legalTermsTitle,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: c.ink,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.legalTermsBody(appName),
                          style: TextStyle(
                            fontSize: 13.5,
                            color: c.inkMuted,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SharePlatform {
  final String name;
  final String glyph;
  final Color color;
  final Color bgTint;
  final IconData? icon;

  const _SharePlatform({
    required this.name,
    required this.glyph,
    required this.color,
    required this.bgTint,
    this.icon,
  });
}

class _ShareDialog extends StatelessWidget {
  final String shareUrl;
  final ValueChanged<String> onSharePlatform;
  final VoidCallback onCopyLink;

  const _ShareDialog({
    required this.shareUrl,
    required this.onSharePlatform,
    required this.onCopyLink,
  });

  static const List<_SharePlatform> _platforms = [
    _SharePlatform(
      name: 'Facebook',
      glyph: 'f',
      color: Color(0xFF1877F2),
      bgTint: Color(0xFFEAF2FE),
    ),
    _SharePlatform(
      name: 'Instagram',
      glyph: '',
      color: Color(0xFFE4405F),
      bgTint: Color(0xFFFDECF2),
      icon: Icons.camera_alt_outlined,
    ),
    _SharePlatform(
      name: 'X',
      glyph: '𝕏',
      color: Color(0xFF111827),
      bgTint: Color(0xFFECEEF1),
    ),
    _SharePlatform(
      name: 'WhatsApp',
      glyph: '',
      color: Color(0xFF25D366),
      bgTint: Color(0xFFE9FBEF),
      icon: Icons.chat_bubble_outline_rounded,
    ),
    _SharePlatform(
      name: 'Snapchat',
      glyph: '',
      color: Color(0xFF171717),
      bgTint: Color(0xFFFFFCE0),
      icon: Icons.notifications_none_rounded,
    ),
    _SharePlatform(
      name: 'Pinterest',
      glyph: 'P',
      color: Color(0xFFBD081C),
      bgTint: Color(0xFFFCECEE),
    ),
    _SharePlatform(
      name: 'Telegram',
      glyph: '',
      color: Color(0xFF26A5E4),
      bgTint: Color(0xFFE8F6FD),
      icon: Icons.send_rounded,
    ),
    _SharePlatform(
      name: 'Reddit',
      glyph: '',
      color: Color(0xFFFF4500),
      bgTint: Color(0xFFFFF0EA),
      icon: Icons.forum_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(top: BorderSide(color: c.border)),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: c.borderStrong,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              // Header
            Row(
              children: [
                Text(
                  l10n.commonShare,
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.4,
                    color: c.ink,
                  ),
                ),
                const Spacer(),
                IconButton(
                  tooltip: l10n.commonClose,
                  visualDensity: VisualDensity.compact,
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close_rounded, size: 22, color: c.ink),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 4-column social sharing grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _platforms.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 16,
                crossAxisSpacing: 8,
                childAspectRatio: 0.78,
              ),
              itemBuilder: (_, index) {
                final platform = _platforms[index];
                final isX = platform.name == 'X';
                final isSnapchat = platform.name == 'Snapchat';
                final circleBg = isDark
                    ? platform.color.withValues(alpha: 0.16)
                    : platform.bgTint;
                final iconColor = isX && isDark ? c.ink : platform.color;

                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => onSharePlatform(platform.name),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: circleBg,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: isSnapchat
                            ? Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFFC00),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.notifications_none_rounded,
                                  size: 18,
                                  color: Color(0xFF171717),
                                ),
                              )
                            : platform.icon != null
                                ? Icon(
                                    platform.icon,
                                    size: 24,
                                    color: iconColor,
                                  )
                                : Text(
                                    platform.glyph,
                                    style: TextStyle(
                                      fontSize: 23,
                                      fontWeight: FontWeight.w800,
                                      color: iconColor,
                                      height: 1,
                                    ),
                                  ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        platform.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          color: c.ink,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            // Page Link section
            Text(
              l10n.settingsPageLink,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: c.ink,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.fromLTRB(14, 4, 6, 4),
              decoration: BoxDecoration(
                color: c.canvas,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: c.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      shareUrl,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color: c.inkMuted,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.settingsCopyLink,
                    visualDensity: VisualDensity.compact,
                    onPressed: onCopyLink,
                    icon: Icon(
                      Icons.copy_rounded,
                      size: 18,
                      color: c.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
          ),
        ),
      ),
    );
  }
}
