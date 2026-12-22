import 'package:material_ui/material_ui.dart';
import '../models/json_document.dart';
import '../theme/app_theme.dart';
import '../widgets/json_editor_logo.dart';
import '../widgets/liquid_glass.dart';

class HomeScreen extends StatelessWidget {
  final List<JsonDocument> files;
  final VoidCallback onNewFile;
  final VoidCallback onOpenBrowse;
  final VoidCallback onOpenSettings;
  final ValueChanged<JsonDocument> onSelectFile;

  const HomeScreen({
    super.key,
    required this.files,
    required this.onNewFile,
    required this.onOpenBrowse,
    required this.onOpenSettings,
    required this.onSelectFile,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: c.canvas,
      body: GlassBackdrop(
        child: Column(
          children: [
            // Compact, minimal iOS-style translucent header (logo + title only)
            CompactGlassHeader(
              leading: const JsonEditorLogo(size: 24),
              title: Text(
                'JSON Editor',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16.5,
                  height: 1.0,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.35,
                  color: c.ink,
                ),
              ),
            ),

            // Main scrollable body
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                children: [
                  // Primary Quick Actions Row
                  Row(
                    children: [
                      Expanded(
                        child: _QuickActionBtn(
                          icon: Icons.add_rounded,
                          label: 'New File',
                          primary: true,
                          onTap: onNewFile,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _QuickActionBtn(
                          icon: Icons.folder_open_outlined,
                          label: 'Open File',
                          onTap: onOpenBrowse,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),

                  // Recent Files Section Header
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Row(
                      children: [
                        Text(
                          'Recent Files',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.1,
                            color: c.inkMuted,
                          ),
                        ),
                        const Spacer(),
                        if (files.isNotEmpty)
                          GestureDetector(
                            onTap: onOpenBrowse,
                            child: Text(
                              'See All',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: c.accentInk,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Recent Files List (clean grouped iOS list with subtle separators)
                  if (files.isEmpty)
                    GlassSurface(
                      borderRadius: 16,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.data_object_rounded,
                            size: 32,
                            color: c.inkDim,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'No JSON files yet',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: c.ink,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Tap New File to create your first document.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              color: c.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    GlassSurface(
                      borderRadius: 16,
                      blur: 16,
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          for (int i = 0; i < files.length; i++) ...[
                            _FileListRow(
                              file: files[i],
                              onTap: () => onSelectFile(files[i]),
                            ),
                            if (i < files.length - 1)
                              Divider(
                                height: 1,
                                thickness: 0.7,
                                indent: 56,
                                endIndent: 16,
                                color: isDark
                                    ? Colors.white.withValues(alpha: 0.07)
                                    : const Color(0xFF1E2235).withValues(alpha: 0.07),
                              ),
                          ],
                        ],
                      ),
                    ),
                ],
              ),
            ),

            // Translucent Bottom Navigation Bar respecting safe areas
            GlassBar(
              topBorder: true,
              child: SafeArea(
                top: false,
                child: SizedBox(
                  height: 60,
                  child: Row(
                    children: [
                      _NavItem(
                        icon: Icons.code_rounded,
                        label: 'Editor',
                        active: true,
                        onTap: () {},
                      ),
                      _NavItem(
                        icon: Icons.add_box_outlined,
                        label: 'New',
                        onTap: onNewFile,
                      ),
                      _NavItem(
                        icon: Icons.folder_outlined,
                        label: 'Files',
                        onTap: onOpenBrowse,
                      ),
                      _NavItem(
                        icon: Icons.settings_outlined,
                        label: 'Settings',
                        onTap: onOpenSettings,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool primary;

  const _QuickActionBtn({
    required this.icon,
    required this.label,
    required this.onTap,
    this.primary = false,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bgColor = primary
        ? (isDark
            ? c.accent.withValues(alpha: 0.24)
            : c.accentSoft.withValues(alpha: 0.88))
        : (isDark
            ? const Color(0xFF1D202A).withValues(alpha: 0.70)
            : Colors.white.withValues(alpha: 0.72));

    final borderColor = primary
        ? (isDark
            ? c.accent.withValues(alpha: 0.45)
            : c.accentBorder.withValues(alpha: 0.55))
        : (isDark
            ? Colors.white.withValues(alpha: 0.10)
            : Colors.white.withValues(alpha: 0.90));

    final fgColor = primary ? c.accentInk : c.ink;

    return GlassSurface(
      borderRadius: 14,
      blur: 14,
      color: bgColor,
      borderColor: borderColor,
      showShadow: true,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: SizedBox(
            height: 48,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 19, color: fgColor),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.2,
                    color: fgColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FileListRow extends StatelessWidget {
  final JsonDocument file;
  final VoidCallback onTap;

  const _FileListRow({required this.file, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: c.accentSoft.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.description_outlined,
                  size: 16,
                  color: c.accentInk,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      file.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.2,
                        color: c.ink,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${file.updated} · ${file.byteSize} B',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.05,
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

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    this.active = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final color = active ? c.accent : c.inkMuted;
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 21, color: color),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                  letterSpacing: -0.1,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
