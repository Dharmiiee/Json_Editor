import 'package:flutter/material.dart';
import '../models/json_document.dart';
import '../theme/app_theme.dart';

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
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          children: [
              // 1. Application Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const _AppLogoMark(size: 44),
                      const SizedBox(width: 12),
                      Text(
                        'JSON Editor',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.5,
                          color: c.ink,
                        ),
                      ),
                    ],
                  ),
                  _GlassIconButton(
                    icon: Icons.tune_rounded,
                    onTap: onOpenSettings,
                  ),
                ],
              ),
              const SizedBox(height: 22),

              // 2. Liquid Glass Workspace Card (no fake JSON code)
              Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isDark
                        ? const [Color(0xFF231F44), Color(0xFF1A2740), Color(0xFF162C2E)]
                        : const [Color(0xFFE9E4FF), Color(0xFFDCEBFF), Color(0xFFD9F6F3)],
                  ),
                  border: Border.all(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.1)
                        : Colors.white.withValues(alpha: 0.9),
                    width: 1.2,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6256DB).withValues(alpha: isDark ? 0.18 : 0.10),
                      blurRadius: 28,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    // Subtle soft pink highlight blob in top-right
                    Positioned(
                      right: -36,
                      top: -36,
                      child: Container(
                        width: 130,
                        height: 130,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: (isDark ? const Color(0xFF6256DB) : const Color(0xFFF9E3F0))
                              .withValues(alpha: isDark ? 0.22 : 0.65),
                        ),
                      ),
                    ),
                    // Subtle abstract floating document layers
                    Positioned(
                      right: 18,
                      bottom: 18,
                      child: _AbstractDocLayers(isDark: isDark),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'YOUR SPACE, YOUR DATA',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.4,
                              color: isDark ? const Color(0xFFC7C2FF) : const Color(0xFF534AC9),
                            ),
                          ),
                          const SizedBox(height: 12),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 260),
                            child: Text(
                              'Everything starts with an idea.',
                              style: TextStyle(
                                fontSize: 28,
                                height: 1.15,
                                letterSpacing: -0.7,
                                fontWeight: FontWeight.w700,
                                color: c.ink,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 245),
                            child: Text(
                              'Create, organize and perfect your JSON files in your own private workspace.',
                              style: TextStyle(
                                fontSize: 13.5,
                                height: 1.4,
                                color: c.heroSub,
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? Colors.white.withValues(alpha: 0.08)
                                  : Colors.white.withValues(alpha: 0.72),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isDark
                                    ? Colors.white.withValues(alpha: 0.1)
                                    : Colors.white.withValues(alpha: 0.9),
                              ),
                            ),
                            child: Text(
                              'Simple tools. Smarter workflow.',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: isDark ? const Color(0xFFD5D2FF) : const Color(0xFF4A43B5),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // 3. New File & Open File Buttons
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 52,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF7B70F2), Color(0xFF6256DB)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF6256DB).withValues(alpha: 0.32),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: onNewFile,
                          borderRadius: BorderRadius.circular(16),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add_rounded, size: 20, color: Colors.white),
                              SizedBox(width: 8),
                              Text(
                                'New file',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      height: 52,
                      decoration: BoxDecoration(
                        color: c.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isDark ? c.border : const Color(0xFFE2E5F2),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.04),
                            blurRadius: 14,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: onOpenBrowse,
                          borderRadius: BorderRadius.circular(16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.folder_open_rounded, size: 19, color: c.ink),
                              const SizedBox(width: 8),
                              Text(
                                'Open file',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                  color: c.ink,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 26),

              // 4. Recently Opened Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Recent files',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.3,
                          color: c.ink,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Pick up where you left off.',
                        style: TextStyle(fontSize: 12.5, color: c.inkMuted),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: onOpenBrowse,
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF6256DB),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      'View all',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isDark ? const Color(0xFFC5C1FF) : const Color(0xFF6256DB),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Recent File Cards
              ...files.take(3).map(
                    (file) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: InkWell(
                        onTap: () => onSelectFile(file),
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          constraints: const BoxConstraints(minHeight: 70),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: c.surface,
                            border: Border.all(
                              color: isDark ? c.border : const Color(0xFFE9E6FB),
                            ),
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF6256DB).withValues(alpha: isDark ? 0.08 : 0.04),
                                blurRadius: 14,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: isDark ? const Color(0xFF262348) : const Color(0xFFE9E4FF),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                alignment: Alignment.center,
                                child: Icon(
                                  Icons.description_rounded,
                                  size: 20,
                                  color: isDark ? const Color(0xFFC5C1FF) : const Color(0xFF6256DB),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      file.name,
                                      style: TextStyle(
                                        fontSize: 14.5,
                                        fontWeight: FontWeight.w600,
                                        color: c.ink,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      '${file.updated}  ·  ${file.byteSize} B',
                                      style: TextStyle(fontSize: 12, color: c.inkMuted),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(Icons.chevron_right_rounded, size: 20, color: c.inkMuted),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

              // 5. Footer
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.lock_outline_rounded, size: 13, color: c.inkMuted),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        'Your data stays yours. Private and stored on this device.',
                        style: TextStyle(fontSize: 11.5, color: c.inkMuted),
                        overflow: TextOverflow.ellipsis,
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

class _AbstractDocLayers extends StatelessWidget {
  final bool isDark;
  const _AbstractDocLayers({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final layerBg = isDark
        ? Colors.white.withValues(alpha: 0.08)
        : Colors.white.withValues(alpha: 0.55);
    final layerBorder = isDark
        ? Colors.white.withValues(alpha: 0.14)
        : Colors.white.withValues(alpha: 0.85);

    return SizedBox(
      width: 68,
      height: 76,
      child: Stack(
        children: [
          Positioned(
            right: 0,
            top: 0,
            child: Transform.rotate(
              angle: 0.16,
              child: Container(
                width: 48,
                height: 60,
                decoration: BoxDecoration(
                  color: layerBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: layerBorder),
                ),
              ),
            ),
          ),
          Positioned(
            left: 4,
            bottom: 0,
            child: Transform.rotate(
              angle: -0.06,
              child: Container(
                width: 50,
                height: 62,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF28254A).withValues(alpha: 0.78)
                      : Colors.white.withValues(alpha: 0.78),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: layerBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 4,
                      width: 24,
                      decoration: BoxDecoration(
                        color: const Color(0xFF6256DB).withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      height: 4,
                      width: 18,
                      decoration: BoxDecoration(
                        color: const Color(0xFF4FB3AE).withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      height: 4,
                      width: 28,
                      decoration: BoxDecoration(
                        color: const Color(0xFF6256DB).withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AppLogoMark extends StatelessWidget {
  final double size;
  const _AppLogoMark({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF8C82F8), Color(0xFF6256DB)],
        ),
        borderRadius: BorderRadius.circular(13),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6256DB).withValues(alpha: 0.32),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.description_rounded,
            size: size * 0.54,
            color: Colors.white.withValues(alpha: 0.96),
          ),
          Positioned(
            right: size * 0.14,
            bottom: size * 0.14,
            child: Container(
              width: size * 0.25,
              height: size * 0.25,
              decoration: BoxDecoration(
                color: const Color(0xFFD9F6F3),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Icon(
                Icons.data_object_rounded,
                size: 8.5,
                color: Color(0xFF534AC9),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GlassIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _GlassIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(13),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: c.surface,
          border: Border.all(color: c.border),
          borderRadius: BorderRadius.circular(13),
        ),
        child: Icon(icon, size: 20, color: c.ink),
      ),
    );
  }
}
