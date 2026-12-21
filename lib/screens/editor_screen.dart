import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/json_document.dart';
import 'settings_screen.dart';
import '../theme/app_theme.dart';
import '../widgets/sheets.dart';

class EditorScreen extends StatefulWidget {
  final JsonDocument? document;
  final EditorSettings editorSettings;
  final ValueChanged<JsonDocument> onSaveDocument;
  final bool isFirstTime;

  const EditorScreen({
    super.key,
    required this.document,
    required this.editorSettings,
    required this.onSaveDocument,
    this.isFirstTime = false,
  });

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  late TextEditingController _controller;
  late String _docName;
  late String _savedContent;
  late bool _isNewDoc;
  bool _isTreeMode = false;
  final List<String> _history = [];
  final List<String> _redoStack = [];
  final Set<String> _collapsedPaths = {r'$.cache', r'$.tags'};
  String _selectedPath = '\$';
  bool _showSearch = false;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _isNewDoc = widget.document == null;
    _docName = widget.document?.name ?? 'Untitled.json';
    final initialText = widget.document != null
        ? widget.document!.content
        : (widget.isFirstTime ? JsonDocument.helloWorldExample : '');
    _savedContent = widget.document?.content ?? '';
    _controller = TextEditingController(text: initialText);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg), duration: const Duration(seconds: 2)));
  }

  void _insertText(String text) {
    _history.add(_controller.text);
    _redoStack.clear();
    final sel = _controller.selection;
    final start = sel.start >= 0 ? sel.start : _controller.text.length;
    final end = sel.end >= 0 ? sel.end : _controller.text.length;
    final next = _controller.text.replaceRange(start, end, text);
    _controller.value = TextEditingValue(
      text: next,
      selection: TextSelection.collapsed(offset: start + text.length),
    );
    setState(() {});
  }

  void _formatJson() {
    try {
      final parsed = jsonDecode(_controller.text);
      _history.add(_controller.text);
      _redoStack.clear();
      final indent = ' ' * widget.editorSettings.indentSize;
      _controller.text = JsonEncoder.withIndent(indent).convert(parsed);
      setState(() {});
      _toast('Formatted JSON');
    } catch (_) {
      _toast('Fix syntax errors before formatting');
    }
  }

  void _minifyJson() {
    try {
      final parsed = jsonDecode(_controller.text);
      _history.add(_controller.text);
      _controller.text = jsonEncode(parsed);
      setState(() {});
      _toast('Minified JSON');
    } catch (_) {
      _toast('Fix syntax errors before minifying');
    }
  }

  void _copyJson() {
    Clipboard.setData(ClipboardData(text: _controller.text));
    _toast('Copied JSON to clipboard');
  }

  Future<void> _saveFlow() async {
    final name = await showSaveJsonDialog(context, initialName: _docName);
    if (name == null || name.trim().isEmpty) return;
    var finalName = name.trim();
    if (!finalName.endsWith('.json')) finalName += '.json';

    final doc = JsonDocument(
      id: widget.document?.id ?? 'doc_${DateTime.now().millisecondsSinceEpoch}',
      name: finalName,
      content: _controller.text,
      updated: 'Edited just now',
    );
    widget.onSaveDocument(doc);
    setState(() {
      _docName = finalName;
      _savedContent = _controller.text;
      _isNewDoc = false;
    });
    _toast('Saved $finalName');
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final validation = JsonValidationResult.validate(
      _controller.text,
      isNewDraft: _isNewDoc,
    );
    final isDirty = _controller.text != _savedContent;
    final subtitle = _isNewDoc
        ? 'New document · Unsaved'
        : isDirty
            ? 'Local file · Unsaved changes'
            : 'On this device · ${utf8.encode(_controller.text).length} B';

    return Scaffold(
      backgroundColor: c.canvas,
      body: SafeArea(
        child: Column(
          children: [
            // Document header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  _HeaderBtn(
                    icon: Icons.chevron_left,
                    onTap: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _docName,
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: c.ink),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 3),
                        Text(subtitle, style: TextStyle(fontSize: 11, color: c.inkMuted)),
                      ],
                    ),
                  ),
                  _HeaderBtn(
                    icon: Icons.search,
                    onTap: () => setState(() => _showSearch = !_showSearch),
                  ),
                  const SizedBox(width: 6),
                  _HeaderBtn(
                    icon: Icons.more_horiz,
                    onTap: () => showDocumentActionsSheet(
                      context,
                      onFormat: _formatJson,
                      onMinify: _minifyJson,
                      onValidate: () => _toast(
                        validation.status == ValidationStatus.valid
                            ? 'Valid JSON'
                            : 'Syntax error found',
                      ),
                      onCopy: _copyJson,
                      onShare: () => showShareJsonSheet(
                        context,
                        fileName: _docName,
                        byteSize: utf8.encode(_controller.text).length,
                        onCopy: _copyJson,
                        onShareDest: (dest) => _toast('Shared $_docName via $dest'),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Workspace
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  children: [
                    if (!_isTreeMode && _showSearch) ...[
                      Container(
                        height: 44,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: c.surface,
                          border: Border.all(color: c.border),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.search, size: 16, color: c.inkMuted),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                onChanged: (v) => setState(() => _searchQuery = v),
                                style: TextStyle(fontSize: 13, color: c.ink),
                                decoration: InputDecoration(
                                  hintText: 'Find in JSON...',
                                  hintStyle: TextStyle(fontSize: 13, color: c.inkMuted),
                                  border: InputBorder.none,
                                  isDense: true,
                                ),
                              ),
                            ),
                            if (_searchQuery.isNotEmpty)
                              Text(
                                '${RegExp.escape(_searchQuery).allMatches(_controller.text).length} hits',
                                style: AppTheme.mono(size: 11, color: c.accentInk),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                    // Mode switcher
                    Container(
                      height: 52,
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: c.surface,
                        border: Border.all(color: c.border),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          _ModeTab(
                            icon: Icons.code,
                            label: 'Code',
                            active: !_isTreeMode,
                            onTap: () => setState(() => _isTreeMode = false),
                          ),
                          const SizedBox(width: 4),
                          _ModeTab(
                            icon: Icons.account_tree_outlined,
                            label: 'Tree',
                            active: _isTreeMode,
                            onTap: () => setState(() => _isTreeMode = true),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 11),

                    // Main Card
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: c.editorBg,
                          border: Border.all(color: c.border),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          children: [
                            Container(
                              height: 34,
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              color: c.surface,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    _isTreeMode ? 'STRUCTURE' : 'JSON SOURCE',
                                    style: AppTheme.mono(size: 10, color: c.accentInk),
                                  ),
                                  Text(
                                    _isTreeMode ? 'ROOT KEYS' : 'UTF-8  ·  2 SPACES',
                                    style: AppTheme.mono(size: 10, color: c.inkMuted),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: _isTreeMode
                                  ? _buildTreeView(c)
                                  : _buildCodeView(c),
                            ),
                            Container(
                              height: 46,
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              color: c.surface,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _StatusPill(validation: validation),
                                  Text(
                                    _isTreeMode ? 'Path: $_selectedPath' : 'Ln 1, Col 1',
                                    style: AppTheme.mono(size: 10.5, color: c.inkMuted),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    if (!_isTreeMode && validation.status == ValidationStatus.invalid) ...[
                      const SizedBox(height: 11),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
                        decoration: BoxDecoration(
                          color: c.lineError,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.warning_amber_rounded, size: 17, color: c.error),
                            const SizedBox(width: 9),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    validation.errorTitle ?? 'Syntax error',
                                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: c.error),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    validation.errorHint ?? '',
                                    style: TextStyle(fontSize: 11, color: c.ink),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],

                    if (_isTreeMode) ...[
                      const SizedBox(height: 11),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: c.accentSoft,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.account_tree_outlined, size: 16, color: c.accentInk),
                            const SizedBox(width: 7),
                            Expanded(
                              child: Text(
                                'Tap a chevron to expand or collapse a group.',
                                style: TextStyle(fontSize: 11, color: c.accentInk),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            // Shortcut bar
            if (!_isTreeMode)
              Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                color: c.surface,
                child: Row(
                  children: ['{', '}', '[', ']', ':', ',', '"', '⇥']
                      .map(
                        (ch) => Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2.5),
                            child: InkWell(
                              onTap: () => _insertText(ch == '⇥' ? '  ' : ch),
                              borderRadius: BorderRadius.circular(6),
                              child: Container(
                                height: 44,
                                decoration: BoxDecoration(
                                  color: c.lineActive,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                alignment: Alignment.center,
                                child: Text(ch, style: AppTheme.mono(size: 15, color: c.ink)),
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),

            // Editor tools
            Container(
              height: 65,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
              color: c.canvas,
              child: Row(
                children: [
                  _ToolBtn(
                    icon: Icons.undo,
                    label: 'Undo',
                    onTap: () {
                      if (_history.isNotEmpty) {
                        _redoStack.add(_controller.text);
                        _controller.text = _history.removeLast();
                        setState(() {});
                      } else {
                        _toast('Nothing to undo');
                      }
                    },
                  ),
                  const SizedBox(width: 6),
                  _ToolBtn(
                    icon: Icons.redo,
                    label: 'Redo',
                    onTap: () {
                      if (_redoStack.isNotEmpty) {
                        _history.add(_controller.text);
                        _controller.text = _redoStack.removeLast();
                        setState(() {});
                      } else {
                        _toast('Nothing to redo');
                      }
                    },
                  ),
                  const SizedBox(width: 6),
                  _ToolBtn(icon: Icons.format_align_left, label: 'Format', onTap: _formatJson),
                  const SizedBox(width: 6),
                  _ToolBtn(
                    icon: Icons.check,
                    label: 'Validate',
                    onTap: () => _toast(
                      validation.status == ValidationStatus.valid
                          ? 'Valid JSON'
                          : 'Syntax error found',
                    ),
                  ),
                  const SizedBox(width: 6),
                  _ToolBtn(icon: Icons.save_outlined, label: 'Save', accent: true, onTap: _saveFlow),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCodeView(AppColors c) {
    final showPlaceholder = _isNewDoc && !widget.isFirstTime;
    return Padding(
      padding: const EdgeInsets.all(10),
      child: TextField(
        controller: _controller,
        maxLines: null,
        expands: true,
        onChanged: (_) => setState(() {}),
        style: AppTheme.mono(size: widget.editorSettings.fontSize, color: c.ink),
        decoration: InputDecoration(
          border: InputBorder.none,
          isDense: true,
          hintText: showPlaceholder ? JsonDocument.helloWorldExample : null,
          hintStyle: AppTheme.mono(
            size: widget.editorSettings.fontSize,
            color: c.inkDim.withValues(alpha: 0.45),
          ),
        ),
      ),
    );
  }

  Widget _buildTreeView(AppColors c) {
    try {
      final parsed = jsonDecode(_controller.text);
      final rows = <Widget>[];
      _collectTreeRows(parsed, 'root', '\$', 0, rows, c);
      return ListView(padding: const EdgeInsets.all(8), children: rows);
    } catch (_) {
      return Center(
        child: Text(
          'Fix syntax errors in Code view to inspect the JSON tree.',
          style: TextStyle(fontSize: 13, color: c.error),
        ),
      );
    }
  }

  void _collectTreeRows(
    dynamic value,
    String key,
    String path,
    int depth,
    List<Widget> rows,
    AppColors c,
  ) {
    final isMap = value is Map;
    final isList = value is List;
    final indent = depth == 0 ? 9.0 : 22.0 + (depth - 1) * 18.0;
    final collapsed = _collapsedPaths.contains(path);

    if (isMap || isList) {
      final entries = isMap
          ? value.entries.map((e) => MapEntry(e.key.toString(), e.value)).toList()
          : (value as List).asMap().entries.map((e) => MapEntry(e.key.toString(), e.value)).toList();
      final typeLabel = isList
          ? 'array · ${entries.length}'
          : depth == 0
              ? 'Object · ${entries.length} keys'
              : 'object · ${entries.length}';

      rows.add(
        InkWell(
          onTap: () => setState(() {
            if (collapsed) {
              _collapsedPaths.remove(path);
            } else {
              _collapsedPaths.add(path);
            }
            _selectedPath = path;
          }),
          borderRadius: BorderRadius.circular(6),
          child: Container(
            height: 42,
            padding: EdgeInsets.only(left: indent, right: 12),
            decoration: BoxDecoration(
              color: _selectedPath == path ? c.lineActive : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [
                Icon(
                  collapsed ? Icons.chevron_right : Icons.keyboard_arrow_down,
                  size: 16,
                  color: c.accentInk,
                ),
                const SizedBox(width: 8),
                Text(key, style: AppTheme.mono(size: 13, color: c.ink)),
                const SizedBox(width: 8),
                Text(typeLabel, style: TextStyle(fontSize: 11, color: c.inkMuted)),
              ],
            ),
          ),
        ),
      );

      if (!collapsed) {
        for (final entry in entries) {
          _collectTreeRows(entry.value, entry.key, '$path.${entry.key}', depth + 1, rows, c);
        }
      }
    } else {
      final valColor = value is String
          ? c.validCode
          : (value is bool || value == null)
              ? c.boolCode
              : c.accentInk;
      final typeName = value == null ? 'null' : value.runtimeType.toString().toLowerCase();
      final displayVal = value is String ? '"$value"' : '$value';

      rows.add(
        InkWell(
          onTap: () => setState(() => _selectedPath = path),
          borderRadius: BorderRadius.circular(6),
          child: Container(
            height: 42,
            padding: EdgeInsets.only(left: indent + 5, right: 12),
            decoration: BoxDecoration(
              color: _selectedPath == path ? c.lineActive : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(color: c.inkDim, shape: BoxShape.circle),
                ),
                const SizedBox(width: 8),
                Text(key, style: AppTheme.mono(size: 13, color: c.ink)),
                const SizedBox(width: 8),
                Expanded(child: Text(typeName, style: TextStyle(fontSize: 11, color: c.inkMuted))),
                Text(displayVal, style: AppTheme.mono(size: 11, color: valColor)),
              ],
            ),
          ),
        ),
      );
    }
  }
}

class _HeaderBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _HeaderBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: c.surface,
          border: Border.all(color: c.border),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 20, color: c.ink),
      ),
    );
  }
}

class _ModeTab extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _ModeTab({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(7),
        child: Container(
          height: 44,
          decoration: BoxDecoration(
            color: active ? c.accentSoft : Colors.transparent,
            borderRadius: BorderRadius.circular(7),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: active ? c.accentInk : c.inkMuted),
              const SizedBox(width: 7),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: active ? c.accentInk : c.inkMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final JsonValidationResult validation;
  const _StatusPill({required this.validation});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final color = validation.status == ValidationStatus.valid
        ? c.valid
        : validation.status == ValidationStatus.invalid
            ? c.error
            : c.warn;

    return Container(
      height: 34,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: c.surface,
        border: Border.all(color: c.border),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(width: 7, height: 7, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Text(validation.label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: color)),
        ],
      ),
    );
  }
}

class _ToolBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool accent;
  final VoidCallback onTap;

  const _ToolBtn({
    required this.icon,
    required this.label,
    this.accent = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          height: 55,
          decoration: BoxDecoration(
            color: accent ? c.accentSoft : c.surface,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: accent ? c.accentInk : c.ink),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  color: accent ? c.accentInk : c.inkMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
