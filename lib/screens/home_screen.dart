import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/json_document.dart';
import '../theme/app_theme.dart';
import '../widgets/json_editor_logo.dart';
import '../widgets/liquid_glass.dart';

class HomeScreen extends StatefulWidget {
  final List<JsonDocument> files;
  final ValueChanged<String> onCreateFile;
  final VoidCallback onOpenBrowse;
  final VoidCallback onOpenSettings;
  final ValueChanged<JsonDocument> onSelectFile;
  final ValueChanged<JsonDocument> onOpenExternalFile;
  final VoidCallback? onOpenTreeView;
  final VoidCallback? onOpenValidate;

  const HomeScreen({
    super.key,
    required this.files,
    required this.onCreateFile,
    required this.onOpenBrowse,
    required this.onOpenSettings,
    required this.onSelectFile,
    required this.onOpenExternalFile,
    this.onOpenTreeView,
    this.onOpenValidate,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  late final AnimationController _entranceController;
  late final Animation<double> _heroFade;
  late final Animation<Offset> _heroSlide;
  late final Animation<double> _getStartedFade;
  late final Animation<Offset> _getStartedSlide;
  late final Animation<double> _quickAccessFade;
  late final Animation<Offset> _quickAccessSlide;
  late final Animation<double> _exploreFade;
  late final Animation<Offset> _exploreSlide;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 620),
    );

    _heroFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOutCubic),
    );
    _heroSlide = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(_heroFade);

    _getStartedFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.14, 0.68, curve: Curves.easeOutCubic),
    );
    _getStartedSlide = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(_getStartedFade);

    _quickAccessFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.28, 0.84, curve: Curves.easeOutCubic),
    );
    _quickAccessSlide = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(_quickAccessFade);

    _exploreFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.42, 1.0, curve: Curves.easeOutCubic),
    );
    _exploreSlide = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(_exploreFade);

    _entranceController.forward();
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchController.clear();
        _searchQuery = '';
      }
    });
  }

  String _generateUniqueFileName() {
    final existingNames = widget.files.map((f) => f.name.toLowerCase()).toSet();
    const base = 'untitled';
    const ext = '.json';
    const initial = '$base$ext';
    if (!existingNames.contains(initial)) {
      return initial;
    }
    var index = 1;
    while (existingNames.contains('${base}_$index$ext')) {
      index++;
    }
    return '${base}_$index$ext';
  }

  Future<void> _createNewFileDirectly() async {
    final name = await showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (_) => _CreateFileDialog(
        initialName: _generateUniqueFileName(),
        existingNames: widget.files.map((f) => f.name.toLowerCase()).toSet(),
      ),
    );
    if (name != null && mounted) {
      widget.onCreateFile(name);
    }
  }

  void _openEditorQuickAction() {
    if (widget.files.isNotEmpty) {
      widget.onSelectFile(widget.files.first);
    } else {
      _createNewFileDirectly();
    }
  }

  Future<void> _importJsonFile(BuildContext context) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
        withData: true,
      );
      if (!context.mounted) return;
      if (result == null || result.files.isEmpty) {
        return; // User cancelled selection
      }

      final picked = result.files.single;
      String content;
      if (picked.bytes != null) {
        content = utf8.decode(picked.bytes!);
      } else if (picked.path != null && picked.path!.isNotEmpty) {
        content = await File(picked.path!).readAsString();
      } else {
        _showError(context, AppLocalizations.of(context).errorCouldNotReadFile);
        return;
      }

      // Validate JSON before opening, preserving original formatting.
      try {
        jsonDecode(content);
      } on FormatException catch (e) {
        if (!context.mounted) return;
        _showError(context, AppLocalizations.of(context).errorInvalidJsonFile(e.message));
        return;
      }

      var fileName = picked.name.trim();
      if (fileName.isEmpty) fileName = 'imported.json';
      if (!fileName.toLowerCase().endsWith('.json')) {
        fileName = '$fileName.json';
      }

      final doc = JsonDocument(
        id: 'imp_${DateTime.now().millisecondsSinceEpoch}',
        name: fileName,
        content: content,
        updated: 'Imported just now',
      );
      widget.onOpenExternalFile(doc);
    } on FormatException {
      if (!context.mounted) return;
      _showError(context, AppLocalizations.of(context).errorInvalidUtf8);
    } catch (e) {
      if (!context.mounted) return;
      _showError(context, AppLocalizations.of(context).errorImportFailed(e.toString()));
    }
  }

  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Theme.of(context).colorScheme.error,
          duration: const Duration(seconds: 4),
        ),
      );
  }

  Future<void> _showOpenFromUrlDialog(BuildContext context) async {
    final doc = await showDialog<JsonDocument>(
      context: context,
      barrierDismissible: true,
      builder: (_) => const _OpenFromUrlDialog(),
    );
    if (doc != null && mounted) {
      widget.onOpenExternalFile(doc);
    }
  }

  Widget _stagger(
    Animation<double> fade,
    Animation<Offset> slide,
    Widget child,
  ) {
    return FadeTransition(
      opacity: fade,
      child: SlideTransition(position: slide, child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);
    final query = _searchQuery.trim().toLowerCase();
    final searchResults = query.isEmpty
        ? widget.files
        : widget.files
            .where((f) => f.name.toLowerCase().contains(query))
            .toList();

    return Scaffold(
      backgroundColor: c.canvas,
      body: GlassBackdrop(
        child: Column(
          children: [
            // 1. Compact Header / Top Controls
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
                child: Row(
                  children: [
                    const JsonEditorLogo(size: 40),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.appTitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 20,
                              height: 1.1,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.45,
                              color: c.ink,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l10n.appSubtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: c.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    _HeaderIconButton(
                      icon: _isSearching
                          ? Icons.close_rounded
                          : Icons.search_rounded,
                      tooltip: _isSearching
                          ? l10n.homeCloseSearch
                          : l10n.homeSearchFiles,
                      active: _isSearching,
                      size: 42,
                      iconSize: 22,
                      onTap: _toggleSearch,
                    ),
                  ],
                ),
              ),
            ),

            // Inline search bar (smoothly revealed when active)
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              child: _isSearching
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
                      child: Container(
                        height: 42,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: c.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: c.border),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.search_rounded,
                                size: 18, color: c.inkMuted),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                controller: _searchController,
                                autofocus: true,
                                onChanged: (v) =>
                                    setState(() => _searchQuery = v),
                                style: TextStyle(fontSize: 14, color: c.ink),
                                decoration: InputDecoration(
                                  hintText: l10n.homeSearchHint,
                                  hintStyle: TextStyle(
                                      fontSize: 14, color: c.inkMuted),
                                  border: InputBorder.none,
                                  isDense: true,
                                ),
                              ),
                            ),
                            if (_searchQuery.isNotEmpty)
                              GestureDetector(
                                onTap: () {
                                  _searchController.clear();
                                  setState(() => _searchQuery = '');
                                },
                                child: Icon(Icons.cancel_rounded,
                                    size: 17, color: c.inkDim),
                              ),
                          ],
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),

            // Main content area
            Expanded(
              child: _isSearching
                  ? _buildSearchResults(searchResults, c)
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
                      children: [
                        // 2. Premium Welcome Banner
                        _stagger(
                          _heroFade,
                          _heroSlide,
                          const _WelcomeBanner(),
                        ),
                        const SizedBox(height: 22),

                        // 3. Get Started Section
                        _stagger(
                          _getStartedFade,
                          _getStartedSlide,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _SectionTitle(l10n.homeGetStarted),
                              const SizedBox(height: 10),
                              IntrinsicHeight(
                                child: Row(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Expanded(
                                      child: _GetStartedCard(
                                        icon: Icons.note_add_outlined,
                                        title: l10n.homeCreateNewFile,
                                        subtitle: l10n.homeStartFromScratch,
                                        onTap: _createNewFileDirectly,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: _GetStartedCard(
                                        icon: Icons.upload_file_outlined,
                                        title: l10n.homeImportFile,
                                        subtitle: l10n.homeBrowseDeviceStorage,
                                        onTap: () => _importJsonFile(context),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 22),

                        // 4. Quick Access Section (single bordered container)
                        _stagger(
                          _quickAccessFade,
                          _quickAccessSlide,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _SectionTitle(l10n.homeQuickAccess),
                              const SizedBox(height: 10),
                              Container(
                                decoration: BoxDecoration(
                                  color: c.surface,
                                  borderRadius: BorderRadius.circular(18),
                                  border: Border.all(color: c.border),
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: Column(
                                  children: [
                                    _QuickAccessRow(
                                      icon: Icons.history_rounded,
                                      title: l10n.homeRecentFiles,
                                      subtitle: l10n.homeRecentFilesSubtitle(
                                        widget.files.length,
                                      ),
                                      onTap: widget.onOpenBrowse,
                                    ),
                                    Divider(
                                      height: 1,
                                      thickness: 1,
                                      indent: 66,
                                      endIndent: 16,
                                      color: c.border,
                                    ),
                                    _QuickAccessRow(
                                      icon: Icons.link_rounded,
                                      title: l10n.homeOpenWithUrl,
                                      subtitle: l10n.homeOpenWithUrlSubtitle,
                                      onTap: () =>
                                          _showOpenFromUrlDialog(context),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 22),

                        // 5. Explore JSON Section
                        _stagger(
                          _exploreFade,
                          _exploreSlide,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _SectionTitle(l10n.homeExploreJson),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: _ExploreToolCard(
                                      icon: Icons.edit_note_rounded,
                                      label: l10n.homeEditor,
                                      onTap: _openEditorQuickAction,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: _ExploreToolCard(
                                      icon: Icons.account_tree_outlined,
                                      label: l10n.homeTreeView,
                                      onTap: widget.onOpenTreeView ??
                                          widget.onOpenBrowse,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: _ExploreToolCard(
                                      icon: Icons.verified_outlined,
                                      label: l10n.commonValidate,
                                      onTap: widget.onOpenValidate ??
                                          widget.onOpenBrowse,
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

            // Bottom Navigation Bar
            GlassBar(
              topBorder: true,
              child: SafeArea(
                top: false,
                child: SizedBox(
                  height: 60,
                  child: Row(
                    children: [
                      _NavItem(
                        icon: Icons.home_rounded,
                        label: l10n.navHome,
                        active: true,
                        onTap: () {},
                      ),
                      _NavItem(
                        icon: Icons.add_box_outlined,
                        label: l10n.navNew,
                        onTap: _createNewFileDirectly,
                      ),
                      _NavItem(
                        icon: Icons.folder_outlined,
                        label: l10n.navFiles,
                        onTap: widget.onOpenBrowse,
                      ),
                      _NavItem(
                        icon: Icons.settings_outlined,
                        label: l10n.navSettings,
                        onTap: widget.onOpenSettings,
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

  Widget _buildSearchResults(List<JsonDocument> results, AppColors c) {
    if (results.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.search_off_rounded, size: 36, color: c.inkDim),
              const SizedBox(height: 10),
              Text(
                AppLocalizations.of(context).homeNoMatchingFiles,
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w600,
                  color: c.ink,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                AppLocalizations.of(context).homeTryDifferentFilename,
                style: TextStyle(fontSize: 13.5, color: c.inkMuted),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: results.length,
      separatorBuilder: (_, __) => Divider(
        height: 1,
        thickness: 0.7,
        indent: 62,
        endIndent: 20,
        color: c.border,
      ),
      itemBuilder: (_, index) {
        final file = results[index];
        return _FileListRow(
          file: file,
          onTap: () => widget.onSelectFile(file),
        );
      },
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool active;
  final double size;
  final double iconSize;

  const _HeaderIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.active = false,
    this.size = 38,
    this.iconSize = 19,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: active ? c.accentSoft : c.surface,
        borderRadius: BorderRadius.circular(13),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(13),
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              border: Border.all(
                color: active ? c.accentBorder : c.border,
              ),
            ),
            alignment: Alignment.center,
            child: Icon(
              icon,
              size: iconSize,
              color: active ? c.accent : c.ink,
            ),
          ),
        ),
      ),
    );
  }
}

class _CapsuleIconButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final bool active;
  final VoidCallback onTap;

  const _CapsuleIconButton({
    required this.icon,
    required this.tooltip,
    this.active = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          width: 34,
          height: 34,
          child: Icon(
            icon,
            size: 18,
            color: active ? c.accent : c.ink,
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: const EdgeInsets.only(left: 2),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.25,
          color: c.ink,
        ),
      ),
    );
  }
}

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 20, 14, 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: c.heroBorder),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [c.heroStart, c.heroEnd],
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.homeWelcomeEyebrow,
                  style: TextStyle(
                    fontSize: 10.5,
                    height: 1.35,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                    color: c.accent,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.homeWelcomeTitle1,
                  style: TextStyle(
                    fontSize: 25,
                    height: 1.08,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.6,
                    color: c.ink,
                  ),
                ),
                Text(
                  l10n.homeWelcomeTitle2,
                  style: TextStyle(
                    fontSize: 24,
                    height: 1.12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.5,
                    color: c.accent,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.homeWelcomeSubtitle,
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.38,
                    color: c.heroSub,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 104,
            height: 112,
            child: CustomPaint(
              painter: _JsonDocumentIllustrationPainter(
                cardColor: c.surface,
                borderColor: c.heroBorder,
                accentColor: c.accent,
                accentSoftColor: c.accentSoft,
                mutedLineColor: c.inkDim,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _JsonDocumentIllustrationPainter extends CustomPainter {
  final Color cardColor;
  final Color borderColor;
  final Color accentColor;
  final Color accentSoftColor;
  final Color mutedLineColor;

  _JsonDocumentIllustrationPainter({
    required this.cardColor,
    required this.borderColor,
    required this.accentColor,
    required this.accentSoftColor,
    required this.mutedLineColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Back stacked card (subtle depth, crisp geometric edge)
    canvas.save();
    canvas.translate(size.width * 0.56, size.height * 0.48);
    canvas.rotate(0.11);
    final backRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset.zero, width: 72, height: 88),
      const Radius.circular(12),
    );
    canvas.drawRRect(
      backRect,
      Paint()..color = accentSoftColor,
    );
    canvas.drawRRect(
      backRect,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    canvas.restore();

    // Front JSON document card
    final docRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(8, 12, 76, 90),
      const Radius.circular(13),
    );
    canvas.drawRRect(docRect, Paint()..color = cardColor);
    canvas.drawRRect(
      docRect,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );

    // Top miniature header dots
    final dotPaint = Paint()..color = accentColor.withValues(alpha: 0.75);
    canvas.drawCircle(const Offset(20, 25), 2.5, dotPaint);
    canvas.drawCircle(
      const Offset(28, 25),
      2.5,
      Paint()..color = mutedLineColor.withValues(alpha: 0.35),
    );

    // Minimalist JSON syntax lines
    final linePaint = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 3.2;

    // Opening brace bar
    linePaint.color = accentColor;
    canvas.drawLine(const Offset(19, 39), const Offset(27, 39), linePaint);

    // Key-value rows
    linePaint.color = accentColor.withValues(alpha: 0.55);
    canvas.drawLine(const Offset(27, 51), const Offset(43, 51), linePaint);
    linePaint.color = mutedLineColor.withValues(alpha: 0.38);
    canvas.drawLine(const Offset(49, 51), const Offset(69, 51), linePaint);

    linePaint.color = accentColor.withValues(alpha: 0.55);
    canvas.drawLine(const Offset(27, 63), const Offset(39, 63), linePaint);
    linePaint.color = mutedLineColor.withValues(alpha: 0.38);
    canvas.drawLine(const Offset(45, 63), const Offset(72, 63), linePaint);

    linePaint.color = accentColor.withValues(alpha: 0.55);
    canvas.drawLine(const Offset(27, 75), const Offset(47, 75), linePaint);
    linePaint.color = mutedLineColor.withValues(alpha: 0.38);
    canvas.drawLine(const Offset(53, 75), const Offset(64, 75), linePaint);

    // Closing brace bar
    linePaint.color = accentColor;
    canvas.drawLine(const Offset(19, 87), const Offset(27, 87), linePaint);
  }

  @override
  bool shouldRepaint(covariant _JsonDocumentIllustrationPainter oldDelegate) {
    return cardColor != oldDelegate.cardColor ||
        borderColor != oldDelegate.borderColor ||
        accentColor != oldDelegate.accentColor ||
        accentSoftColor != oldDelegate.accentSoftColor ||
        mutedLineColor != oldDelegate.mutedLineColor;
  }
}

class _GetStartedCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _GetStartedCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  State<_GetStartedCard> createState() => _GetStartedCardState();
}

class _GetStartedCardState extends State<_GetStartedCard> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) {
      setState(() => _pressed = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return AnimatedScale(
      scale: _pressed ? 0.97 : 1.0,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOutCubic,
      child: Container(
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: c.border),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onHighlightChanged: _setPressed,
            onTap: () {
              HapticFeedback.lightImpact();
              widget.onTap();
            },
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 16, 14, 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: c.accentSoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Icon(widget.icon, size: 20, color: c.accent),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.25,
                      color: c.ink,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    widget.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      color: c.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _QuickAccessRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuickAccessRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: c.accentSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Icon(icon, size: 20, color: c.accent),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.25,
                        color: c.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: c.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, size: 20, color: c.inkDim),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExploreToolCard extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ExploreToolCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  State<_ExploreToolCard> createState() => _ExploreToolCardState();
}

class _ExploreToolCardState extends State<_ExploreToolCard> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) {
      setState(() => _pressed = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return AnimatedScale(
      scale: _pressed ? 0.97 : 1.0,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOutCubic,
      child: Container(
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: c.border),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onHighlightChanged: _setPressed,
            onTap: () {
              HapticFeedback.lightImpact();
              widget.onTap();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: c.accentSoft,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    alignment: Alignment.center,
                    child: Icon(widget.icon, size: 19, color: c.accent),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.15,
                      color: c.ink,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CreateFileDialog extends StatefulWidget {
  final String initialName;
  final Set<String> existingNames;

  const _CreateFileDialog({
    required this.initialName,
    required this.existingNames,
  });

  @override
  State<_CreateFileDialog> createState() => _CreateFileDialogState();
}

class _CreateFileDialogState extends State<_CreateFileDialog> {
  late final TextEditingController _nameController;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    final dotIndex = widget.initialName.toLowerCase().lastIndexOf('.json');
    final cursorOffset = dotIndex >= 0 ? dotIndex : widget.initialName.length;
    _nameController.selection = TextSelection.collapsed(offset: cursorOffset);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _submit() {
    final l10n = AppLocalizations.of(context);
    var name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _errorText = l10n.errorEmptyFileName);
      return;
    }
    if (!name.toLowerCase().endsWith('.json')) {
      name = '$name.json';
    }
    if (name.toLowerCase() == '.json') {
      setState(() => _errorText = l10n.errorNameBeforeJson);
      return;
    }
    if (widget.existingNames.contains(name.toLowerCase())) {
      setState(() => _errorText = l10n.errorFileExists);
      return;
    }
    Navigator.pop(context, name);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      backgroundColor: c.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      scrollable: true,
      title: Text(
        l10n.dialogSaveNewFile,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
          color: c.ink,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.dialogEnterFileName,
            style: TextStyle(fontSize: 13.5, color: c.inkMuted),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _nameController,
            autofocus: true,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
            onChanged: (_) {
              if (_errorText != null) setState(() => _errorText = null);
            },
            style: TextStyle(fontSize: 14, color: c.ink),
            decoration: InputDecoration(
              filled: true,
              fillColor: c.canvas,
              hintText: 'untitled.json',
              hintStyle: TextStyle(color: c.inkDim),
              errorText: _errorText,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: c.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: c.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: c.accent, width: 1.5),
              ),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.commonCancel, style: TextStyle(color: c.inkMuted)),
        ),
        FilledButton(
          onPressed: _submit,
          style: FilledButton.styleFrom(
            backgroundColor: c.accent,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }
}

class _OpenFromUrlDialog extends StatefulWidget {
  const _OpenFromUrlDialog();

  @override
  State<_OpenFromUrlDialog> createState() => _OpenFromUrlDialogState();
}

class _OpenFromUrlDialogState extends State<_OpenFromUrlDialog> {
  final TextEditingController _urlController = TextEditingController();
  bool _loading = false;
  String? _errorText;

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  Future<void> _fetchJson() async {
    final l10n = AppLocalizations.of(context);
    final rawUrl = _urlController.text.trim();
    final uri = Uri.tryParse(rawUrl);
    if (rawUrl.isEmpty ||
        uri == null ||
        !(uri.scheme == 'http' || uri.scheme == 'https') ||
        uri.host.isEmpty) {
      setState(() => _errorText = l10n.errorInvalidUrl);
      return;
    }

    setState(() {
      _loading = true;
      _errorText = null;
    });

    final client = HttpClient();
    client.connectionTimeout = const Duration(seconds: 10);
    try {
      final request = await client.getUrl(uri);
      final response = await request.close();
      if (response.statusCode < 200 || response.statusCode >= 300) {
        setState(
            () => _errorText = l10n.errorHttpStatus(response.statusCode));
        return;
      }
      final body = await response.transform(utf8.decoder).join();
      final decoded = jsonDecode(body);
      final pretty = const JsonEncoder.withIndent('  ').convert(decoded);

      var name =
          uri.pathSegments.isNotEmpty ? uri.pathSegments.last : 'remote.json';
      if (name.isEmpty) name = 'remote.json';
      if (!name.toLowerCase().endsWith('.json')) name = '$name.json';

      final doc = JsonDocument(
        id: 'url_${DateTime.now().millisecondsSinceEpoch}',
        name: name,
        content: pretty,
        updated: 'Loaded from URL',
      );
      if (mounted) {
        Navigator.pop(context, doc);
      }
    } on FormatException {
      setState(() => _errorText = l10n.errorUrlNotJson);
    } on SocketException {
      setState(() => _errorText = l10n.errorNetwork);
    } catch (_) {
      setState(() => _errorText = l10n.errorCouldNotLoadUrl);
    } finally {
      client.close(force: true);
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      backgroundColor: c.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      scrollable: true,
      title: Text(
        l10n.homeOpenWithUrl,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
          color: c.ink,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.dialogPasteJsonUrl,
            style: TextStyle(fontSize: 13.5, color: c.inkMuted),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _urlController,
            autofocus: true,
            enabled: !_loading,
            keyboardType: TextInputType.url,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _fetchJson(),
            style: TextStyle(fontSize: 14, color: c.ink),
            decoration: InputDecoration(
              filled: true,
              fillColor: c.canvas,
              hintText: 'https://example.com/data.json',
              errorText: _errorText,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: c.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: c.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: c.accent, width: 1.5),
              ),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _loading ? null : () => Navigator.pop(context),
          child: Text(
            l10n.commonCancel,
            style: TextStyle(color: c.inkMuted, fontWeight: FontWeight.w600),
          ),
        ),
        FilledButton(
          onPressed: _loading ? null : _fetchJson,
          style: FilledButton.styleFrom(
            backgroundColor: c.accent,
            foregroundColor: Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          ),
          child: _loading
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Text(
                  l10n.commonOpen,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
        ),
      ],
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
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: c.accentSoft.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(9),
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.description_outlined,
                  size: 18,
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
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.2,
                        color: c.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${file.updated} · ${file.byteSize} B',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: c.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, size: 20, color: c.inkDim),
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
