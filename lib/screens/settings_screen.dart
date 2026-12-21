import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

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

class SettingsScreen extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final c = context.colors;
    return Scaffold(
      backgroundColor: c.canvas,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          children: [
            Row(
              children: [
                InkWell(
                  onTap: () => Navigator.pop(context),
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: c.surface,
                      border: Border.all(color: c.border),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.chevron_left, size: 22, color: c.ink),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'Settings',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: c.ink,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 17),
            Text(
              'Appearance',
              style: TextStyle(
                fontSize: 32,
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
