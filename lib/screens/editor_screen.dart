import 'dart:convert';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../models/json_document.dart';
import 'settings_screen.dart';
import '../theme/app_theme.dart';
import '../widgets/json_syntax_controller.dart';
import '../widgets/liquid_glass.dart';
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
  late JsonSyntaxController _controller;
  final FocusNode _editorFocusNode = FocusNode();
  final ScrollController _editorScrollController = ScrollController();
  final ScrollController _gutterScrollController = ScrollController();

  late String _docName;
  late String _savedContent;
  late bool _isNewDoc;
  late int _indentSize;

  bool _isTreeMode = false;
  final List<String> _history = [];
  final List<String> _redoStack = [];
  final Set<String> _collapsedPaths = {r'$.cache', r'$.tags'};
  String _selectedPath = '\$';
  bool _showSearch = false;
  String _searchQuery = '';

  int _cursorLine = 1;
  int _cursorCol = 1;
  late JsonValidationResult _validation;

  @override
  void initState() {
    super.initState();
    _isNewDoc = widget.document == null;
    _docName = widget.document?.name ?? 'Untitled.json';
    _indentSize = widget.editorSettings.indentSize;
    final initialText = widget.document != null
        ? widget.document!.content
        : JsonDocument.helloWorldExample;
    _savedContent = widget.document?.content ?? initialText;
    _controller = JsonSyntaxController(text: initialText);
    _validation = JsonValidationResult.validate(initialText, isNewDraft: _isNewDoc);
    _controller.addListener(_onControllerChanged);

    _editorScrollController.addListener(() {
      if (_gutterScrollController.hasClients &&
          _gutterScrollController.offset != _editorScrollController.offset) {
        _gutterScrollController.jumpTo(_editorScrollController.offset);
      }
    });
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerChanged);
    _controller.dispose();
    _editorFocusNode.dispose();
    _editorScrollController.dispose();
    _gutterScrollController.dispose();
    super.dispose();
  }

  void _onControllerChanged() {
    final text = _controller.text;
    final sel = _controller.selection;
    final offset = sel.baseOffset.clamp(0, text.length);
    final before = text.substring(0, offset).split('\n');
    final nextLine = before.length;
    final nextCol = before.last.length + 1;
    final nextBrackets = findMatchingBrackets(text, offset);
    final nextValidation = JsonValidationResult.validate(text, isNewDraft: false);

    _controller.matchingBracketOffsets = nextBrackets;
    _controller.errorLine = nextValidation.errorLine;

    if (nextLine != _cursorLine ||
        nextCol != _cursorCol ||
        nextValidation.status != _validation.status ||
        nextValidation.errorTitle != _validation.errorTitle ||
        nextValidation.errorLine != _validation.errorLine ||
        nextValidation.errorCol != _validation.errorCol) {
      setState(() {
        _cursorLine = nextLine;
        _cursorCol = nextCol;
        _validation = nextValidation;
      });
    } else {
      // Keep UI in sync for dirty status / byte count
      setState(() {});
    }
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(msg),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _insertText(String text, {int? cursorOffset}) {
    final current = _controller.text;
    _history.add(current);
    _redoStack.clear();

    final sel = _controller.selection;
    final rawStart = sel.isValid ? sel.start.clamp(0, current.length) : current.length;
    final rawEnd = sel.isValid ? sel.end.clamp(0, current.length) : current.length;
    final start = rawStart <= rawEnd ? rawStart : rawEnd;
    final end = rawStart <= rawEnd ? rawEnd : rawStart;

    final next = current.replaceRange(start, end, text);
    final caret = (start + (cursorOffset ?? text.length)).clamp(0, next.length);

    _controller.value = TextEditingValue(
      text: next,
      selection: TextSelection.collapsed(offset: caret),
      composing: TextRange.empty,
    );
    if (!_editorFocusNode.hasFocus) {
      _editorFocusNode.requestFocus();
    }
  }

  void _jumpToError() {
    final line = _validation.errorLine;
    final col = _validation.errorCol;
    if (line == null || col == null) return;
    final lines = _controller.text.split('\n');
    int offset = 0;
    for (int i = 0; i < (line - 1).clamp(0, lines.length - 1); i++) {
      offset += lines[i].length + 1;
    }
    offset = (offset + (col - 1)).clamp(0, _controller.text.length);
    _editorFocusNode.requestFocus();
    _controller.selection = TextSelection.collapsed(offset: offset);
  }

  void _formatJson() {
    try {
      final parsed = jsonDecode(_controller.text);
      _history.add(_controller.text);
      _redoStack.clear();
      final indent = ' ' * _indentSize;
      _controller.text = JsonEncoder.withIndent(indent).convert(parsed);
      _toast('Formatted with $_indentSize spaces');
    } catch (_) {
      _toast('Fix syntax errors before formatting');
    }
  }

  void _minifyJson() {
    try {
      final parsed = jsonDecode(_controller.text);
      _history.add(_controller.text);
      _redoStack.clear();
      _controller.text = jsonEncode(parsed);
      _toast('Minified JSON');
    } catch (_) {
      _toast('Fix syntax errors before minifying');
    }
  }

  void _copyJson() {
    Clipboard.setData(ClipboardData(text: _controller.text));
    _toast('Copied JSON to clipboard');
  }

  Future<void> _renameFlow() async {
    final name = await showSaveJsonDialog(context, initialName: _docName);
    if (name == null || name.trim().isEmpty) return;
    var finalName = name.trim();
    if (!finalName.endsWith('.json')) finalName += '.json';
    setState(() {
      _docName = finalName;
    });
    _toast('Renamed to $finalName');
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

  void _validateNow() {
    final latest = JsonValidationResult.validate(_controller.text, isNewDraft: false);
    setState(() {
      _validation = latest;
      _controller.errorLine = latest.errorLine;
    });
    if (latest.status == ValidationStatus.valid) {
      _toast('Valid JSON');
    } else if (latest.status == ValidationStatus.draft) {
      _toast('Editor is empty');
    } else {
      _toast(latest.errorTitle ?? 'Syntax error found');
    }
  }

  void _toggleIndent() {
    setState(() {
      _indentSize = _indentSize == 2 ? 4 : 2;
    });
    _toast('Indentation set to $_indentSize spaces');
  }

  int _countSearchMatches() {
    if (_searchQuery.isEmpty) return 0;
    return RegExp(RegExp.escape(_searchQuery), caseSensitive: false)
        .allMatches(_controller.text)
        .length;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    _controller.colors = c;

    final isDirty = _controller.text != _savedContent;
    final byteSize = utf8.encode(_controller.text).length;

    return Scaffold(
      backgroundColor: c.canvas,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [
            // A. Top Navigation Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 2, 14, 3),
              child: Row(
                children: [
                  _HeaderBtn(
                    icon: Icons.chevron_left_rounded,
                    tooltip: 'Back',
                    onTap: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: InkWell(
                      onTap: _renameFlow,
                      borderRadius: BorderRadius.circular(8),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    _docName,
                                    style: TextStyle(
                                      fontSize: 15.5,
                                      fontWeight: FontWeight.w700,
                                      color: c.ink,
                                      letterSpacing: -0.2,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(Icons.edit_outlined, size: 13, color: c.inkDim),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: isDirty ? c.warn : c.valid,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  isDirty
                                      ? 'Unsaved · $byteSize B'
                                      : (_isNewDoc ? 'Draft · $byteSize B' : 'Saved · $byteSize B'),
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                    color: isDirty ? c.warn : c.inkMuted,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  _HeaderBtn(
                    icon: _showSearch ? Icons.search_off_rounded : Icons.search_rounded,
                    tooltip: 'Search',
                    active: _showSearch,
                    onTap: () => setState(() {
                      _showSearch = !_showSearch;
                      if (!_showSearch) _searchQuery = '';
                    }),
                  ),
                  const SizedBox(width: 6),
                  _HeaderBtn(
                    icon: Icons.more_horiz_rounded,
                    tooltip: 'More options',
                    onTap: () => showDocumentActionsSheet(
                      context,
                      onFormat: _formatJson,
                      onMinify: _minifyJson,
                      onValidate: _validateNow,
                      onCopy: _copyJson,
                      onShare: () => showShareJsonSheet(
                        context,
                        fileName: _docName,
                        byteSize: byteSize,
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
                padding: const EdgeInsets.fromLTRB(14, 2, 14, 8),
                child: Column(
                  children: [
                    // Optional Search bar
                    if (!_isTreeMode && _showSearch) ...[
                      Container(
                        height: 40,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          color: c.surface,
                          border: Border.all(color: c.borderStrong),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.search_rounded, size: 16, color: c.inkMuted),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                autofocus: true,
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
                            if (_searchQuery.isNotEmpty) ...[
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                decoration: BoxDecoration(
                                  color: c.accentSoft,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  '${_countSearchMatches()} hits',
                                  style: AppTheme.mono(size: 10.5, color: c.accentInk),
                                ),
                              ),
                              const SizedBox(width: 4),
                              InkWell(
                                onTap: () => setState(() => _searchQuery = ''),
                                child: Icon(Icons.close_rounded, size: 16, color: c.inkMuted),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],

                    // B. Code / Tree View Switcher
                    Container(
                      height: 44,
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: c.surface,
                        border: Border.all(color: c.border),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          _ModeTab(
                            icon: Icons.code_rounded,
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
                    const SizedBox(height: 10),

                    // C. Main Editor Card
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
                            // D. JSON Information Bar
                            Container(
                              height: 34,
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                color: c.surface,
                                border: Border(bottom: BorderSide(color: c.border)),
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    _isTreeMode ? 'STRUCTURE' : 'JSON SOURCE',
                                    style: AppTheme.mono(
                                      size: 10,
                                      weight: FontWeight.w600,
                                      color: c.accentInk,
                                    ),
                                  ),
                                  const Spacer(),
                                  if (_isTreeMode)
                                    Text(
                                      'ROOT KEYS',
                                      style: AppTheme.mono(size: 10, color: c.inkMuted),
                                    )
                                  else ...[
                                    Text(
                                      'UTF-8',
                                      style: AppTheme.mono(size: 10, color: c.inkMuted),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 6),
                                      child: Text(
                                        '·',
                                        style: TextStyle(color: c.inkDim, fontSize: 12),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: _toggleIndent,
                                      borderRadius: BorderRadius.circular(5),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                        child: Text(
                                          '$_indentSize SPACES',
                                          style: AppTheme.mono(
                                            size: 10,
                                            weight: FontWeight.w600,
                                            color: c.ink,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),

                            // Editor / Tree body
                            Expanded(
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 180),
                                child: _isTreeMode
                                    ? KeyedSubtree(
                                        key: const ValueKey('tree'),
                                        child: _buildTreeView(c),
                                      )
                                    : KeyedSubtree(
                                        key: const ValueKey('code'),
                                        child: _buildCodeView(c),
                                      ),
                              ),
                            ),

                            // Status bar
                            Container(
                              height: 40,
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                color: c.surface,
                                border: Border(top: BorderSide(color: c.border)),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _StatusPill(validation: _validation),
                                  Text(
                                    _isTreeMode
                                        ? 'Path: $_selectedPath'
                                        : 'Ln $_cursorLine, Col $_cursorCol',
                                    style: AppTheme.mono(size: 10.5, color: c.inkMuted),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // F. Redesigned Error Message Panel
                    if (!_isTreeMode && _validation.status == ValidationStatus.invalid) ...[
                      const SizedBox(height: 9),
                      InkWell(
                        onTap: _jumpToError,
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
                          decoration: BoxDecoration(
                            color: c.lineError,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: c.error.withValues(alpha: 0.35)),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 1),
                                child: Icon(
                                  Icons.error_outline_rounded,
                                  size: 17,
                                  color: c.error,
                                ),
                              ),
                              const SizedBox(width: 9),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            _validation.errorTitle ?? 'Syntax error',
                                            style: TextStyle(
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.w600,
                                              color: c.error,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        if (_validation.errorLine != null)
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 6,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              color: c.error.withValues(alpha: 0.14),
                                              borderRadius: BorderRadius.circular(5),
                                            ),
                                            child: Text(
                                              'Ln ${_validation.errorLine}:${_validation.errorCol ?? 1}',
                                              style: AppTheme.mono(size: 10, color: c.error),
                                            ),
                                          ),
                                      ],
                                    ),
                                    if ((_validation.errorHint ?? '').isNotEmpty) ...[
                                      const SizedBox(height: 2),
                                      Text(
                                        _validation.errorHint!,
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: c.ink.withValues(alpha: 0.85),
                                          height: 1.3,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],

                    if (_isTreeMode) ...[
                      const SizedBox(height: 9),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          color: c.accentSoft,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.account_tree_outlined, size: 15, color: c.accentInk),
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
                height: 46,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: c.surface,
                  border: Border(top: BorderSide(color: c.border)),
                ),
                child: Row(
                  children: [
                    ('{ }', '{}', 1),
                    ('[ ]', '[]', 1),
                    (':', ':', null),
                    (',', ',', null),
                    ('"', '""', 1),
                    ('⇥', ' ' * _indentSize, null),
                  ]
                      .map(
                        (item) => Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2.5),
                            child: InkWell(
                              onTap: () => _insertText(item.$2, cursorOffset: item.$3),
                              borderRadius: BorderRadius.circular(6),
                              child: Container(
                                height: 38,
                                decoration: BoxDecoration(
                                  color: c.lineActive,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  item.$1,
                                  style: AppTheme.mono(size: 14, color: c.ink),
                                ),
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
              height: 62,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: c.surface.withValues(alpha: 0.85),
                border: Border(top: BorderSide(color: c.border)),
              ),
              child: Row(
                children: [
                  _ToolBtn(
                    icon: Icons.undo_rounded,
                    label: 'Undo',
                    onTap: () {
                      if (_history.isNotEmpty) {
                        _redoStack.add(_controller.text);
                        _controller.text = _history.removeLast();
                      } else {
                        _toast('Nothing to undo');
                      }
                    },
                  ),
                  const SizedBox(width: 6),
                  _ToolBtn(
                    icon: Icons.redo_rounded,
                    label: 'Redo',
                    onTap: () {
                      if (_redoStack.isNotEmpty) {
                        _history.add(_controller.text);
                        _controller.text = _redoStack.removeLast();
                      } else {
                        _toast('Nothing to redo');
                      }
                    },
                  ),
                  const SizedBox(width: 6),
                  _ToolBtn(icon: Icons.format_align_left_rounded, label: 'Format', onTap: _formatJson),
                  const SizedBox(width: 6),
                  _ToolBtn(
                    icon: Icons.check_rounded,
                    label: 'Validate',
                    onTap: _validateNow,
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
    final fontSize = widget.editorSettings.fontSize;
    const lineHeight = 1.6;
    final lineCount = '\n'.allMatches(_controller.text).length + 1;
    final showLineNumbers = widget.editorSettings.showLineNumbers;

    final codeStyle = AppTheme.mono(
      size: fontSize,
      color: c.ink,
      height: lineHeight,
    );

    final textField = TextField(
      controller: _controller,
      focusNode: _editorFocusNode,
      scrollController: _editorScrollController,
      maxLines: null,
      expands: true,
      autocorrect: false,
      enableSuggestions: false,
      cursorColor: c.accent,
      cursorWidth: 2.0,
      keyboardType: TextInputType.multiline,
      textAlignVertical: TextAlignVertical.top,
      style: codeStyle,
      decoration: InputDecoration(
        border: InputBorder.none,
        isDense: true,
        contentPadding: const EdgeInsets.fromLTRB(12, 12, 14, 16),
        hintText: '{\n  "key": "value"\n}',
        hintStyle: codeStyle.copyWith(color: c.inkDim.withValues(alpha: 0.45)),
      ),
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showLineNumbers)
          Container(
            width: 38,
            decoration: BoxDecoration(
              color: c.surface.withValues(alpha: 0.45),
              border: Border(right: BorderSide(color: c.border)),
            ),
            child: SingleChildScrollView(
              controller: _gutterScrollController,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(0, 12, 6, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(lineCount, (i) {
                  final lineNum = i + 1;
                  final isError = _validation.errorLine == lineNum;
                  final isActive = _cursorLine == lineNum;
                  return Container(
                    width: double.infinity,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 2),
                    decoration: BoxDecoration(
                      color: isError
                          ? c.lineError
                          : isActive
                              ? c.lineActive
                              : Colors.transparent,
                    ),
                    child: Text(
                      '$lineNum',
                      style: AppTheme.mono(
                        size: fontSize - 1.5,
                        height: (fontSize * lineHeight) / (fontSize - 1.5),
                        color: isError
                            ? c.error
                            : isActive
                                ? c.accentInk
                                : c.inkDim,
                        weight: isActive || isError ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        Expanded(child: textField),
      ],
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
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            'Fix syntax errors in Code view to inspect the JSON tree.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: c.error),
          ),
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
            height: 40,
            padding: EdgeInsets.only(left: indent, right: 12),
            decoration: BoxDecoration(
              color: _selectedPath == path ? c.lineActive : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [
                Icon(
                  collapsed ? Icons.chevron_right_rounded : Icons.keyboard_arrow_down_rounded,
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
            height: 40,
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
                Flexible(
                  child: Text(
                    displayVal,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.mono(size: 11, color: valColor),
                  ),
                ),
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
  final String? tooltip;
  final bool active;

  const _HeaderBtn({
    required this.icon,
    required this.onTap,
    this.tooltip,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return LiquidGlassIconButton(
      icon: icon,
      onTap: onTap,
      tooltip: tooltip,
      active: active,
      size: 30,
      iconSize: 17,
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
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          height: 36,
          decoration: BoxDecoration(
            color: active ? c.accentSoft : Colors.transparent,
            borderRadius: BorderRadius.circular(7),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 15, color: active ? c.accentInk : c.inkMuted),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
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
      height: 28,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6.5,
            height: 6.5,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            validation.label,
            style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: color),
          ),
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
          height: 50,
          decoration: BoxDecoration(
            color: accent ? c.accentSoft : c.surface,
            border: Border.all(color: accent ? c.accentBorder.withValues(alpha: 0.4) : c.border),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 17, color: accent ? c.accentInk : c.ink),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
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
