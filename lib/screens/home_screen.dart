import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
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

  const HomeScreen({
    super.key,
    required this.files,
    required this.onCreateFile,
    required this.onOpenBrowse,
    required this.onOpenSettings,
    required this.onSelectFile,
    required this.onOpenExternalFile,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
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
    final initial = '$base$ext';
    if (!existingNames.contains(initial)) {
      return initial;
    }
    var index = 1;
    while (existingNames.contains('${base}_$index$ext')) {
      index++;
    }
    return '${base}_$index$ext';
  }

  void _createNewFileDirectly() {
    widget.onCreateFile(_generateUniqueFileName());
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
        _showError(context, 'Could not read the selected file.');
        return;
      }

      // Validate JSON before opening, preserving original formatting.
      try {
        jsonDecode(content);
      } on FormatException catch (e) {
        if (!context.mounted) return;
        _showError(context, 'Invalid JSON file: ${e.message}');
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
      _showError(context, 'The selected file is not valid UTF-8 text.');
    } catch (e) {
      if (!context.mounted) return;
      _showError(context, 'Failed to import file: $e');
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

  Future<void> _showCreateFileDialog(BuildContext context) async {
    final existingNames = widget.files.map((f) => f.name.toLowerCase()).toSet();
    final createdName = await showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (_) => _CreateNewFileDialog(existingNames: existingNames),
    );
    if (createdName != null && createdName.isNotEmpty) {
      widget.onCreateFile(createdName);
    }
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

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final query = _searchQuery.trim().toLowerCase();
    final searchResults = query.isEmpty
        ? widget.files
        : widget.files.where((f) => f.name.toLowerCase().contains(query)).toList();

    return Scaffold(
      backgroundColor: c.canvas,
      body: GlassBackdrop(
        child: Column(
          children: [
            // Compact header with JSON Editor title + Search icon (no Settings button)
            CompactGlassHeader(
              leading: const JsonEditorLogo(size: 19),
              title: Text(
                'JSON Editor',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 15,
                  height: 1.0,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                  color: c.ink,
                ),
              ),
              actions: [
                LiquidGlassIconButton(
                  icon: _isSearching ? Icons.close_rounded : Icons.search_rounded,
                  tooltip: _isSearching ? 'Close search' : 'Search files',
                  size: 24,
                  iconSize: 15,
                  onTap: _toggleSearch,
                ),
              ],
            ),

            // Inline search bar when Search icon is active
            if (_isSearching)
              Container(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                decoration: BoxDecoration(
                  color: c.surface,
                  border: Border(bottom: BorderSide(color: c.border)),
                ),
                child: Container(
                  height: 40,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: c.canvas,
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(color: c.border),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search_rounded, size: 18, color: c.inkMuted),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          autofocus: true,
                          onChanged: (v) => setState(() => _searchQuery = v),
                          style: TextStyle(fontSize: 14, color: c.ink),
                          decoration: InputDecoration(
                            hintText: 'Search JSON files...',
                            hintStyle: TextStyle(fontSize: 14, color: c.inkMuted),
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
                          child: Icon(Icons.cancel_rounded, size: 17, color: c.inkDim),
                        ),
                    ],
                  ),
                ),
              ),

            // Main content area
            Expanded(
              child: SafeArea(
                top: false,
                child: _isSearching
                    ? _buildSearchResults(searchResults, c, isDark)
                    : ListView(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                        children: [
                          // A. PRIMARY ACTION — Create New File & Import File
                          _PrimaryNewFileCard(
                            onCreateFile: _createNewFileDirectly,
                            onImportFile: () => _importJsonFile(context),
                          ),
                          const SizedBox(height: 14),

                          // B. SECONDARY ACTION — Recent Files (navigates to full-screen Files page)
                          _SecondaryActionCard(
                            icon: Icons.history_rounded,
                            title: 'Recent Files',
                            subtitle: widget.files.isEmpty
                                ? 'No recent files'
                                : '${widget.files.length} ${widget.files.length == 1 ? 'file' : 'files'}',
                            isDark: isDark,
                            onTap: widget.onOpenBrowse,
                          ),
                          const SizedBox(height: 12),

                          // C. SECONDARY ACTION — Open File with URL
                          _SecondaryActionCard(
                            icon: Icons.link_rounded,
                            title: 'Open File with URL',
                            subtitle: 'Load JSON from a web link',
                            isDark: isDark,
                            onTap: () => _showOpenFromUrlDialog(context),
                          ),
                        ],
                      ),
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
                        label: 'Home',
                        active: true,
                        onTap: () {},
                      ),
                      _NavItem(
                        icon: Icons.add_box_outlined,
                        label: 'New',
                        onTap: _createNewFileDirectly,
                      ),
                      _NavItem(
                        icon: Icons.folder_outlined,
                        label: 'Files',
                        onTap: widget.onOpenBrowse,
                      ),
                      _NavItem(
                        icon: Icons.settings_outlined,
                        label: 'Settings',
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

  Widget _buildSearchResults(
    List<JsonDocument> results,
    AppColors c,
    bool isDark,
  ) {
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
                'No matching files',
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w600,
                  color: c.ink,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Try a different filename.',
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
        color: isDark
            ? Colors.white.withValues(alpha: 0.07)
            : const Color(0xFF1E2235).withValues(alpha: 0.07),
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

class _PrimaryNewFileCard extends StatelessWidget {
  final VoidCallback onCreateFile;
  final VoidCallback onImportFile;

  const _PrimaryNewFileCard({
    required this.onCreateFile,
    required this.onImportFile,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _NewFileActionCard(
              icon: Icons.note_add_outlined,
              label: 'Create New File',
              onTap: onCreateFile,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _NewFileActionCard(
              icon: Icons.file_upload_outlined,
              label: 'Import File',
              onTap: onImportFile,
            ),
          ),
        ],
      ),
    );
  }
}

class _NewFileActionCard extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _NewFileActionCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  State<_NewFileActionCard> createState() => _NewFileActionCardState();
}

class _NewFileActionCardState extends State<_NewFileActionCard> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) {
      setState(() => _pressed = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF1A2230) : const Color(0xFFF3F8FF);
    final borderColor = isDark
        ? const Color(0xFF334A6B).withValues(alpha: 0.7)
        : const Color(0xFFCDE1FF);

    return AnimatedScale(
      scale: _pressed ? 0.97 : 1.0,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOutCubic,
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: borderColor),
          boxShadow: isDark
              ? null
              : [
                  BoxShadow(
                    color: const Color(0xFF1E2235).withValues(alpha: 0.03),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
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
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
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
                    child: Icon(widget.icon, size: 20, color: c.accentInk),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.2,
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

class _SecondaryActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isDark;
  final VoidCallback onTap;

  const _SecondaryActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final bgColor = isDark ? const Color(0xFF1A1D26) : Colors.white;
    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.08)
        : const Color(0xFF1E2235).withValues(alpha: 0.08);

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            height: 74,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: c.accentSoft,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  alignment: Alignment.center,
                  child: Icon(icon, size: 21, color: c.accentInk),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.25,
                          color: c.ink,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: c.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded, size: 21, color: c.inkDim),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OpenOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _OpenOptionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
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
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: c.border),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: c.accentSoft,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Icon(icon, size: 20, color: c.accentInk),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                      style: TextStyle(
                        fontSize: 12,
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

class _CreateNewFileDialog extends StatefulWidget {
  final Set<String> existingNames;

  const _CreateNewFileDialog({required this.existingNames});

  @override
  State<_CreateNewFileDialog> createState() => _CreateNewFileDialogState();
}

class _CreateNewFileDialogState extends State<_CreateNewFileDialog> {
  static const String _extension = '.json';
  static const String _defaultFileName = 'untitled.json';
  static final RegExp _invalidChars = RegExp(r'[\\/:*?"<>|]');

  late final TextEditingController _controller;
  String? _errorText;
  bool _isFixingExtension = false;

  @override
  void initState() {
    super.initState();
    final dotIndex = _defaultFileName.lastIndexOf(_extension);
    _controller = TextEditingController(text: _defaultFileName);
    _controller.selection = TextSelection.collapsed(offset: dotIndex);
    _controller.addListener(_guardExtensionAndCursor);
  }

  void _guardExtensionAndCursor() {
    if (_isFixingExtension) return;
    final text = _controller.text;
    if (!text.endsWith(_extension)) {
      _isFixingExtension = true;
      final base = text.replaceAll(_extension, '').replaceAll('.', '');
      final fixed = '$base$_extension';
      final cursor = _controller.selection.baseOffset.clamp(0, base.length);
      _controller.value = TextEditingValue(
        text: fixed,
        selection: TextSelection.collapsed(offset: cursor),
        composing: TextRange.empty,
      );
      _isFixingExtension = false;
    }
    if (_errorText != null) {
      setState(() => _errorText = null);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_guardExtensionAndCursor);
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final raw = _controller.text.trim();
    final baseName = raw.endsWith(_extension)
        ? raw.substring(0, raw.length - _extension.length).trim()
        : raw;

    if (baseName.isEmpty) {
      setState(() => _errorText = 'Filename cannot be empty.');
      return;
    }
    if (_invalidChars.hasMatch(baseName)) {
      setState(() => _errorText = 'Avoid characters: \\ / : * ? " < > |');
      return;
    }
    final finalName = '$baseName$_extension';
    if (widget.existingNames.contains(finalName.toLowerCase())) {
      setState(() => _errorText = 'A file named "$finalName" already exists.');
      return;
    }
    Navigator.pop(context, finalName);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AlertDialog(
      backgroundColor: isDark ? const Color(0xFF1A1D26) : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      scrollable: true,
      title: Text(
        'Create New File',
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
            'Enter a name for your JSON file.',
            style: TextStyle(fontSize: 13.5, color: c.inkMuted),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _controller,
            autofocus: true,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: c.ink,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: c.surface,
              hintText: 'filename.json',
              errorText: _errorText,
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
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
          child: Text(
            'Cancel',
            style: TextStyle(color: c.inkMuted, fontWeight: FontWeight.w600),
          ),
        ),
        FilledButton(
          onPressed: _submit,
          style: FilledButton.styleFrom(
            backgroundColor: c.accent,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          ),
          child: const Text(
            'Create File',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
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
    final rawUrl = _urlController.text.trim();
    final uri = Uri.tryParse(rawUrl);
    if (rawUrl.isEmpty ||
        uri == null ||
        !(uri.scheme == 'http' || uri.scheme == 'https') ||
        uri.host.isEmpty) {
      setState(() => _errorText = 'Enter a valid http:// or https:// URL.');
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
        setState(() => _errorText = 'Server returned HTTP ${response.statusCode}.');
        return;
      }
      final body = await response.transform(utf8.decoder).join();
      final decoded = jsonDecode(body);
      final pretty = const JsonEncoder.withIndent('  ').convert(decoded);

      var name = uri.pathSegments.isNotEmpty ? uri.pathSegments.last : 'remote.json';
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
      setState(() => _errorText = 'The URL did not return valid JSON.');
    } on SocketException {
      setState(() => _errorText = 'Network error. Check your connection.');
    } catch (_) {
      setState(() => _errorText = 'Could not load JSON from this URL.');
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AlertDialog(
      backgroundColor: isDark ? const Color(0xFF1A1D26) : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      scrollable: true,
      title: Text(
        'Open File with URL',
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
            'Paste a direct link to a JSON file.',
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
              fillColor: c.surface,
              hintText: 'https://example.com/data.json',
              errorText: _errorText,
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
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
            'Cancel',
            style: TextStyle(color: c.inkMuted, fontWeight: FontWeight.w600),
          ),
        ),
        FilledButton(
          onPressed: _loading ? null : _fetchJson,
          style: FilledButton.styleFrom(
            backgroundColor: c.accent,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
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
              : const Text(
                  'Open',
                  style: TextStyle(fontWeight: FontWeight.w600),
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
