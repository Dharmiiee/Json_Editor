import 'package:material_ui/material_ui.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/json_document.dart';
import '../theme/app_theme.dart';
import '../widgets/liquid_glass.dart';

enum _FileSortOption {
  recentlyModified,
  recentlyOpened,
  nameAsc,
  nameDesc,
  oldestFirst,
  newestFirst;

  String label(AppLocalizations l10n) {
    switch (this) {
      case _FileSortOption.recentlyModified:
        return l10n.sortRecentlyModified;
      case _FileSortOption.recentlyOpened:
        return l10n.sortRecentlyOpened;
      case _FileSortOption.nameAsc:
        return l10n.sortNameAsc;
      case _FileSortOption.nameDesc:
        return l10n.sortNameDesc;
      case _FileSortOption.oldestFirst:
        return l10n.sortOldestFirst;
      case _FileSortOption.newestFirst:
        return l10n.sortNewestFirst;
    }
  }
}

class OpenJsonScreen extends StatefulWidget {
  final List<JsonDocument> files;
  final ValueChanged<JsonDocument> onSelectFile;
  final void Function(String id, String newName)? onRenameFile;
  final ValueChanged<String>? onDeleteFile;

  const OpenJsonScreen({
    super.key,
    required this.files,
    required this.onSelectFile,
    this.onRenameFile,
    this.onDeleteFile,
  });

  @override
  State<OpenJsonScreen> createState() => _OpenJsonScreenState();
}

class _OpenJsonScreenState extends State<OpenJsonScreen> {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  _FileSortOption _sortOption = _FileSortOption.recentlyModified;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<JsonDocument> _sorted(List<JsonDocument> list) {
    final copy = List<JsonDocument>.from(list);
    switch (_sortOption) {
      case _FileSortOption.nameAsc:
        copy.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
        break;
      case _FileSortOption.nameDesc:
        copy.sort((a, b) => b.name.toLowerCase().compareTo(a.name.toLowerCase()));
        break;
      case _FileSortOption.oldestFirst:
        return copy.reversed.toList();
      case _FileSortOption.newestFirst:
      case _FileSortOption.recentlyModified:
      case _FileSortOption.recentlyOpened:
        break;
    }
    return copy;
  }

  Future<void> _renameFlow(JsonDocument doc) async {
    const ext = '.json';
    final base = doc.name.endsWith(ext)
        ? doc.name.substring(0, doc.name.length - ext.length)
        : doc.name;
    final controller = TextEditingController(text: doc.name);
    controller.selection = TextSelection.collapsed(offset: base.length);
    String? error;

    final l10n = AppLocalizations.of(context);
    final result = await showDialog<String>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          final c = ctx.colors;
          return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            title: Text(l10n.filesRenameTitle),
            content: TextField(
              controller: controller,
              autofocus: true,
              decoration: InputDecoration(
                hintText: 'filename.json',
                errorText: error,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: (_) {
                if (error != null) setDialogState(() => error = null);
              },
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogCtx),
                child: Text(l10n.commonCancel, style: TextStyle(color: c.inkMuted)),
              ),
              FilledButton(
                onPressed: () {
                  var name = controller.text.trim();
                  if (name.isEmpty) {
                    setDialogState(() => error = l10n.filesRenameEmptyError);
                    return;
                  }
                  if (!name.toLowerCase().endsWith(ext)) name = '$name$ext';
                  if (RegExp(r'[\\/:*?"<>|]').hasMatch(name)) {
                    setDialogState(() => error = l10n.filesRenameInvalidCharsError);
                    return;
                  }
                  Navigator.pop(dialogCtx, name);
                },
                child: Text(l10n.commonRename),
              ),
            ],
          );
        },
      ),
    );
    controller.dispose();

    if (result != null && result != doc.name) {
      widget.onRenameFile?.call(doc.id, result);
      if (mounted) setState(() {});
    }
  }

  Future<void> _deleteFlow(JsonDocument doc) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text(l10n.filesDeleteTitle),
        content: Text(l10n.filesDeleteConfirm(doc.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx, false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogCtx, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            child: Text(l10n.commonDelete),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      widget.onDeleteFile?.call(doc.id);
      if (mounted) setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);
    final query = _query.trim().toLowerCase();
    final filtered = widget.files
        .where((f) => query.isEmpty || f.name.toLowerCase().contains(query))
        .toList();
    final recentFiles = widget.files.take(3).where((f) =>
        query.isEmpty || f.name.toLowerCase().contains(query)).toList();
    final allFiles = _sorted(filtered);

    return Scaffold(
      backgroundColor: c.canvas,
      body: Column(
        children: [
          CompactGlassHeader(
            leading: LiquidGlassIconButton(
              icon: Icons.chevron_left_rounded,
              tooltip: l10n.commonBack,
              size: 28,
              iconSize: 18,
              onTap: () => Navigator.pop(context),
            ),
            title: Text(
              l10n.filesTitle,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.35,
                color: c.ink,
              ),
            ),
            actions: [
              LiquidGlassIconButton(
                icon: _isSearching ? Icons.close_rounded : Icons.search_rounded,
                tooltip: _isSearching
                    ? l10n.homeCloseSearch
                    : l10n.homeSearchFiles,
                size: 28,
                iconSize: 17,
                onTap: () => setState(() {
                  _isSearching = !_isSearching;
                  if (!_isSearching) {
                    _searchController.clear();
                    _query = '';
                  }
                }),
              ),
              const SizedBox(width: 6),
              PopupMenuButton<_FileSortOption>(
                tooltip: l10n.filesSortTooltip,
                icon: Icon(Icons.sort_rounded, size: 20, color: c.ink),
                initialValue: _sortOption,
                onSelected: (opt) => setState(() => _sortOption = opt),
                itemBuilder: (_) => _FileSortOption.values
                    .map(
                      (opt) => PopupMenuItem(
                        value: opt,
                        child: Text(opt.label(l10n)),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),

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
                  border: Border.all(color: c.border),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search_rounded, size: 18, color: c.inkMuted),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        autofocus: true,
                        onChanged: (v) => setState(() => _query = v),
                        style: TextStyle(fontSize: 14, color: c.ink),
                        decoration: InputDecoration(
                          hintText: l10n.homeSearchHint,
                          hintStyle: TextStyle(fontSize: 14, color: c.inkMuted),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                    if (_query.isNotEmpty)
                      GestureDetector(
                        onTap: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                        child: Icon(Icons.cancel_rounded, size: 17, color: c.inkDim),
                      ),
                  ],
                ),
              ),
            ),

          Expanded(
            child: SafeArea(
              top: false,
              child: allFiles.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.folder_off_outlined, size: 38, color: c.inkDim),
                            const SizedBox(height: 12),
                            Text(
                              query.isEmpty
                                  ? l10n.filesEmptyTitle
                                  : l10n.homeNoMatchingFiles,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: c.ink,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              query.isEmpty
                                  ? l10n.filesEmptySubtitle
                                  : l10n.filesNoMatchingSubtitle,
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 13.5, color: c.inkMuted),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                      children: [
                        if (recentFiles.isNotEmpty && query.isEmpty) ...[
                          _SectionLabel(l10n.filesSectionRecent, c),
                          const SizedBox(height: 8),
                          for (final f in recentFiles) ...[
                            _buildFileTile(f, c),
                            const SizedBox(height: 8),
                          ],
                          const SizedBox(height: 14),
                        ],
                        Row(
                          children: [
                            _SectionLabel(l10n.filesSectionAll, c),
                            const Spacer(),
                            Text(
                              _sortOption.label(l10n),
                              style: TextStyle(fontSize: 11.5, color: c.inkMuted),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        for (final f in allFiles) ...[
                          _buildFileTile(f, c),
                          const SizedBox(height: 8),
                        ],
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFileTile(JsonDocument f, AppColors c) {
    return Material(
      color: c.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: () => widget.onSelectFile(f),
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
          decoration: BoxDecoration(
            border: Border.all(color: c.border),
            borderRadius: BorderRadius.circular(14),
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
                child: Text(
                  '{}',
                  style: AppTheme.mono(size: 14, color: c.accentInk),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      f.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: c.ink,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${f.updated} · ${f.byteSize} B',
                      style: TextStyle(fontSize: 12, color: c.inkMuted),
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                icon: Icon(Icons.more_vert_rounded, size: 19, color: c.inkMuted),
                onSelected: (action) {
                  if (action == 'open') {
                    widget.onSelectFile(f);
                  } else if (action == 'rename') {
                    _renameFlow(f);
                  } else if (action == 'delete') {
                    _deleteFlow(f);
                  }
                },
                itemBuilder: (_) {
                  final l10n = AppLocalizations.of(context);
                  return [
                    PopupMenuItem(value: 'open', child: Text(l10n.commonOpen)),
                    PopupMenuItem(
                        value: 'rename', child: Text(l10n.commonRename)),
                    PopupMenuItem(
                        value: 'delete', child: Text(l10n.commonDelete)),
                  ];
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  final AppColors c;

  const _SectionLabel(this.text, this.c);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        text,
        style: AppTheme.mono(
          size: 11,
          weight: FontWeight.w600,
          color: c.accentInk,
        ),
      ),
    );
  }
}
