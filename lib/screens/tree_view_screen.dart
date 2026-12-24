import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/json_document.dart';
import '../theme/app_theme.dart';
import '../widgets/liquid_glass.dart';

class TreeViewScreen extends StatefulWidget {
  final JsonDocument? document;
  final VoidCallback? onOpenEditor;

  const TreeViewScreen({
    super.key,
    required this.document,
    this.onOpenEditor,
  });

  @override
  State<TreeViewScreen> createState() => _TreeViewScreenState();
}

class _TreeViewScreenState extends State<TreeViewScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _expandedPaths = <String>{'root'};
  String _query = '';
  bool _parsedOk = false;
  dynamic _rootValue;
  String? _parseError;
  final Set<String> _allContainerPaths = <String>{};

  @override
  void initState() {
    super.initState();
    _parseDocument();
  }

  @override
  void didUpdateWidget(covariant TreeViewScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.document?.id != widget.document?.id ||
        oldWidget.document?.content != widget.document?.content) {
      _parseDocument();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _parseDocument() {
    _allContainerPaths.clear();
    final doc = widget.document;
    if (doc == null || doc.content.trim().isEmpty) {
      _parsedOk = false;
      _rootValue = null;
      _parseError = doc == null ? 'No JSON file is open.' : 'This file is empty.';
      return;
    }
    try {
      _rootValue = jsonDecode(doc.content);
      _parsedOk = true;
      _parseError = null;
      _collectContainerPaths(_rootValue, 'root');
      if (_expandedPaths.isEmpty) {
        _expandedPaths.add('root');
      }
    } on FormatException catch (e) {
      _parsedOk = false;
      _rootValue = null;
      _parseError = e.message;
    }
  }

  void _collectContainerPaths(dynamic value, String path) {
    if (value is Map) {
      _allContainerPaths.add(path);
      for (final entry in value.entries) {
        _collectContainerPaths(entry.value, '$path.${entry.key}');
      }
    } else if (value is List) {
      _allContainerPaths.add(path);
      for (var i = 0; i < value.length; i++) {
        _collectContainerPaths(value[i], '$path[$i]');
      }
    }
  }

  void _expandAll() {
    setState(() {
      _expandedPaths
        ..clear()
        ..addAll(_allContainerPaths);
    });
  }

  void _collapseAll() {
    setState(() {
      _expandedPaths
        ..clear()
        ..add('root');
    });
  }

  void _toggleNode(String path) {
    setState(() {
      if (_expandedPaths.contains(path)) {
        _expandedPaths.remove(path);
      } else {
        _expandedPaths.add(path);
      }
    });
  }

  void _copyText(String label, String value) {
    Clipboard.setData(ClipboardData(text: value));
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.treeCopiedLabel(label)),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  bool _matchesQuery(String keyLabel, dynamic value, String q) {
    if (q.isEmpty) return true;
    if (keyLabel.toLowerCase().contains(q)) return true;
    if (value == null) return 'null'.contains(q);
    if (value is Map) {
      return value.entries.any(
        (e) => _matchesQuery(e.key.toString(), e.value, q),
      );
    }
    if (value is List) {
      for (var i = 0; i < value.length; i++) {
        if (_matchesQuery('[$i]', value[i], q)) return true;
      }
      return false;
    }
    return value.toString().toLowerCase().contains(q);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);
    final doc = widget.document;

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
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.homeTreeView,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.3,
                                color: c.ink,
                              ),
                            ),
                            Text(
                              doc?.name ?? l10n.treeNoActiveFile,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11.5,
                                color: c.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (_parsedOk) ...[
                        IconButton(
                          tooltip: l10n.treeExpandAll,
                          icon: Icon(Icons.unfold_more_rounded,
                              size: 21, color: c.accent),
                          onPressed: _expandAll,
                        ),
                        IconButton(
                          tooltip: l10n.treeCollapseAll,
                          icon: Icon(Icons.unfold_less_rounded,
                              size: 21, color: c.inkMuted),
                          onPressed: _collapseAll,
                        ),
                      ],
                      if (widget.onOpenEditor != null)
                        IconButton(
                          tooltip: l10n.treeOpenInEditor,
                          icon: Icon(Icons.edit_note_rounded,
                              size: 22, color: c.accent),
                          onPressed: widget.onOpenEditor,
                        ),
                      const SizedBox(width: 4),
                    ],
                  ),
                ),
              ),
            ),
            if (_parsedOk)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: TextField(
                  controller: _searchController,
                  onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
                  style: TextStyle(fontSize: 14, color: c.ink),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: c.surface,
                    hintText: l10n.treeSearchHint,
                    hintStyle: TextStyle(color: c.inkDim, fontSize: 13.5),
                    prefixIcon:
                        Icon(Icons.search_rounded, size: 19, color: c.inkMuted),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            icon: Icon(Icons.close_rounded,
                                size: 18, color: c.inkMuted),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          )
                        : null,
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: c.border),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: c.border),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: c.accent, width: 1.4),
                    ),
                  ),
                ),
              ),
            Expanded(
              child: !_parsedOk
                  ? _EmptyTreeState(
                      message: _parseError ?? l10n.treeUnableToParse,
                      hasFile: doc != null,
                      onOpenEditor: widget.onOpenEditor,
                    )
                  : SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 32),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: c.surface,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: c.border),
                        ),
                        child: _buildNode(
                          context,
                          keyLabel: 'root',
                          value: _rootValue,
                          path: 'root',
                          depth: 0,
                          isRoot: true,
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNode(
    BuildContext context, {
    required String keyLabel,
    required dynamic value,
    required String path,
    required int depth,
    bool isRoot = false,
  }) {
    final c = context.colors;
    if (_query.isNotEmpty && !_matchesQuery(keyLabel, value, _query)) {
      return const SizedBox.shrink();
    }

    final isMap = value is Map;
    final isList = value is List;
    final isContainer = isMap || isList;
    final isExpanded = _query.isNotEmpty || _expandedPaths.contains(path);

    if (isContainer) {
      final count = isMap ? value.length : value.length;
      final badge = isMap ? '{ $count }' : '[ $count ]';

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => _toggleNode(path),
            onLongPress: () => _copyText(
              keyLabel,
              const JsonEncoder.withIndent('  ').convert(value),
            ),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: EdgeInsets.fromLTRB(depth * 14.0, 5, 4, 5),
              child: Row(
                children: [
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_down_rounded
                        : Icons.keyboard_arrow_right_rounded,
                    size: 18,
                    color: c.inkMuted,
                  ),
                  const SizedBox(width: 2),
                  Flexible(
                    child: Text(
                      isRoot ? (widget.document?.name ?? 'root') : keyLabel,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.mono(
                        size: 13,
                        weight: FontWeight.w600,
                        color: c.ink,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      color: c.accentSoft,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      badge,
                      style: AppTheme.mono(
                        size: 11,
                        weight: FontWeight.w600,
                        color: c.accent,
                      ),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    iconSize: 15,
                    tooltip: AppLocalizations.of(context).treeCopyNode,
                    icon: Icon(Icons.copy_rounded, color: c.inkDim),
                    onPressed: () => _copyText(
                      keyLabel,
                      const JsonEncoder.withIndent('  ').convert(value),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded) ...[
            if (isMap)
              for (final entry in value.entries)
                _buildNode(
                  context,
                  keyLabel: entry.key.toString(),
                  value: entry.value,
                  path: '$path.${entry.key}',
                  depth: depth + 1,
                )
            else
              for (var i = 0; i < value.length; i++)
                _buildNode(
                  context,
                  keyLabel: '[$i]',
                  value: value[i],
                  path: '$path[$i]',
                  depth: depth + 1,
                ),
          ],
        ],
      );
    }

    // Primitive leaf node
    final Color valueColor;
    final String displayValue;
    if (value == null) {
      valueColor = c.inkMuted;
      displayValue = 'null';
    } else if (value is String) {
      valueColor = c.validCode;
      displayValue = '"$value"';
    } else if (value is num) {
      valueColor = c.accent;
      displayValue = value.toString();
    } else if (value is bool) {
      valueColor = c.boolCode;
      displayValue = value.toString();
    } else {
      valueColor = c.ink;
      displayValue = value.toString();
    }

    return InkWell(
      onTap: () => _copyText(keyLabel, value?.toString() ?? 'null'),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: EdgeInsets.fromLTRB(depth * 14.0 + 20, 5, 4, 5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$keyLabel: ',
              style: AppTheme.mono(
                size: 13,
                weight: FontWeight.w500,
                color: c.ink,
              ),
            ),
            Expanded(
              child: Text(
                displayValue,
                style: AppTheme.mono(
                  size: 13,
                  weight: FontWeight.w500,
                  color: valueColor,
                ),
              ),
            ),
            Icon(Icons.copy_rounded, size: 13, color: c.inkDim),
            const SizedBox(width: 6),
          ],
        ),
      ),
    );
  }
}

class _EmptyTreeState extends StatelessWidget {
  final String message;
  final bool hasFile;
  final VoidCallback? onOpenEditor;

  const _EmptyTreeState({
    required this.message,
    required this.hasFile,
    this.onOpenEditor,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: c.accentSoft,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(Icons.account_tree_outlined,
                  size: 28, color: c.accent),
            ),
            const SizedBox(height: 16),
            Text(
              hasFile ? l10n.treeCannotBuild : l10n.treeNoActiveJsonFile,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: c.ink,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13.5, color: c.inkMuted, height: 1.4),
            ),
            if (onOpenEditor != null) ...[
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: onOpenEditor,
                style: FilledButton.styleFrom(
                  backgroundColor: c.accent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.edit_note_rounded, size: 18),
                label: Text(
                  hasFile ? l10n.treeFixInEditor : l10n.treeCreateOpenFile,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
