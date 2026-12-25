import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import '../l10n/generated/app_localizations.dart';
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
  final ValueChanged<String>? onDeleteDocument;
  final bool isFirstTime;

  const EditorScreen({
    super.key,
    required this.document,
    required this.editorSettings,
    required this.onSaveDocument,
    this.onDeleteDocument,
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
  final ScrollController _horizontalScrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  late String _docName;
  late String _savedContent;
  late bool _isNewDoc;
  late int _indentSize;

  static const int _maxHistoryLength = 100;
  static const Duration _typingCoalesceWindow = Duration(milliseconds: 500);

  bool _isTreeMode = false;
  final List<TextEditingValue> _history = [];
  final List<TextEditingValue> _redoStack = [];
  late TextEditingValue _lastRecordedValue;
  bool _isApplyingHistory = false;
  DateTime? _lastEditTime;
  int _lastEditDelta = 0;
  final Set<String> _collapsedPaths = {r'$.cache', r'$.tags'};
  String _selectedPath = '\$';
  bool _showSearch = false;
  String _searchQuery = '';
  List<TextRange> _searchMatches = const [];
  int _activeSearchIndex = -1;

  int _cursorLine = 1;
  int _cursorCol = 1;
  late JsonValidationResult _validation;
  String? _dismissedErrorKey;

  String _errorKeyFor(JsonValidationResult v) =>
      '${v.errorTitle ?? ''}|${v.errorHint ?? ''}|${v.errorLine ?? ''}|${v.errorCol ?? ''}';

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
    _lastRecordedValue = _controller.value;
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
  void didUpdateWidget(covariant EditorScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.editorSettings.indentSize !=
        oldWidget.editorSettings.indentSize) {
      _indentSize = widget.editorSettings.indentSize;
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerChanged);
    _controller.dispose();
    _editorFocusNode.dispose();
    _editorScrollController.dispose();
    _gutterScrollController.dispose();
    _horizontalScrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _pushHistorySnapshot(TextEditingValue snapshot) {
    if (_history.isNotEmpty && _history.last.text == snapshot.text) {
      return;
    }
    _history.add(
      snapshot.copyWith(composing: TextRange.empty),
    );
    if (_history.length > _maxHistoryLength) {
      _history.removeAt(0);
    }
  }

  void _applyHistoryValue(TextEditingValue target) {
    final len = target.text.length;
    final rawStart = target.selection.isValid ? target.selection.start.clamp(0, len) : len;
    final rawEnd = target.selection.isValid ? target.selection.end.clamp(0, len) : len;
    final clamped = TextEditingValue(
      text: target.text,
      selection: TextSelection(baseOffset: rawStart, extentOffset: rawEnd),
      composing: TextRange.empty,
    );

    _isApplyingHistory = true;
    try {
      _controller.value = clamped;
      _lastRecordedValue = clamped;
      _lastEditTime = null;
      _lastEditDelta = 0;
    } finally {
      _isApplyingHistory = false;
    }
  }

  void _undo() {
    if (_history.isEmpty) {
      _toast(AppLocalizations.of(context).editorNothingToUndo);
      return;
    }
    final current = _controller.value.copyWith(composing: TextRange.empty);
    _redoStack.add(current);
    final previous = _history.removeLast();
    _applyHistoryValue(previous);
  }

  void _redo() {
    if (_redoStack.isEmpty) {
      _toast(AppLocalizations.of(context).editorNothingToRedo);
      return;
    }
    final current = _controller.value.copyWith(composing: TextRange.empty);
    _pushHistorySnapshot(current);
    final next = _redoStack.removeLast();
    _applyHistoryValue(next);
  }

  void _recordControllerEdit(TextEditingValue current) {
    if (_isApplyingHistory) return;
    if (current.text == _lastRecordedValue.text) {
      // Selection-only change; keep latest selection for accurate restore.
      _lastRecordedValue = current.copyWith(composing: TextRange.empty);
      return;
    }

    final now = DateTime.now();
    final delta = current.text.length - _lastRecordedValue.text.length;
    final isSingleCharEdit = delta.abs() == 1;
    final sameDirection =
        (delta > 0 && _lastEditDelta > 0) || (delta < 0 && _lastEditDelta < 0);
    final withinWindow = _lastEditTime != null &&
        now.difference(_lastEditTime!) <= _typingCoalesceWindow;

    final shouldCoalesce =
        _history.isNotEmpty && isSingleCharEdit && sameDirection && withinWindow;

    if (!shouldCoalesce) {
      _pushHistorySnapshot(_lastRecordedValue);
    }

    _redoStack.clear();
    _lastRecordedValue = current.copyWith(composing: TextRange.empty);
    _lastEditTime = now;
    _lastEditDelta = delta;
  }

  void _onControllerChanged() {
    final currentValue = _controller.value;
    _recordControllerEdit(currentValue);

    final text = currentValue.text;
    final sel = currentValue.selection;
    final offset = sel.baseOffset.clamp(0, text.length);
    final before = text.substring(0, offset).split('\n');
    final nextLine = before.length;
    final nextCol = before.last.length + 1;
    final nextBrackets = findMatchingBrackets(text, offset);
    final nextValidation = JsonValidationResult.validate(text, isNewDraft: false);

    _controller.matchingBracketOffsets = nextBrackets;
    _controller.errorLine = nextValidation.errorLine;

    if (_searchQuery.isNotEmpty) {
      final matches = JsonSyntaxController.findSearchMatches(text, _searchQuery);
      final nextActive = matches.isEmpty
          ? -1
          : (_activeSearchIndex < 0
              ? 0
              : _activeSearchIndex.clamp(0, matches.length - 1));
      _searchMatches = matches;
      _activeSearchIndex = nextActive;
      _controller.searchQuery = _searchQuery;
      _controller.searchMatches = matches;
      _controller.activeSearchMatchIndex = nextActive;
    }

    if (nextLine != _cursorLine ||
        nextCol != _cursorCol ||
        nextValidation.status != _validation.status ||
        nextValidation.errorTitle != _validation.errorTitle ||
        nextValidation.errorLine != _validation.errorLine ||
        nextValidation.errorCol != _validation.errorCol) {
      final validationChanged = nextValidation.status != _validation.status ||
          nextValidation.errorTitle != _validation.errorTitle ||
          nextValidation.errorLine != _validation.errorLine ||
          nextValidation.errorCol != _validation.errorCol;
      setState(() {
        _cursorLine = nextLine;
        _cursorCol = nextCol;
        _validation = nextValidation;
        if (validationChanged) {
          _dismissedErrorKey = null;
        }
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
    final current = _controller.value;
    final currentText = current.text;
    _pushHistorySnapshot(current);
    _redoStack.clear();
    _lastEditTime = null;
    _lastEditDelta = 0;

    final sel = current.selection;
    final rawStart = sel.isValid ? sel.start.clamp(0, currentText.length) : currentText.length;
    final rawEnd = sel.isValid ? sel.end.clamp(0, currentText.length) : currentText.length;
    final start = rawStart <= rawEnd ? rawStart : rawEnd;
    final end = rawStart <= rawEnd ? rawEnd : rawStart;

    final next = currentText.replaceRange(start, end, text);
    final caret = (start + (cursorOffset ?? text.length)).clamp(0, next.length);

    final nextValue = TextEditingValue(
      text: next,
      selection: TextSelection.collapsed(offset: caret),
      composing: TextRange.empty,
    );
    _isApplyingHistory = true;
    try {
      _controller.value = nextValue;
      _lastRecordedValue = nextValue;
    } finally {
      _isApplyingHistory = false;
    }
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
      final indent = ' ' * _indentSize;
      final formatted = JsonEncoder.withIndent(indent).convert(parsed);
      if (formatted != _controller.text) {
        _pushHistorySnapshot(_controller.value);
        _redoStack.clear();
        _lastEditTime = null;
        _lastEditDelta = 0;
        final nextValue = TextEditingValue(
          text: formatted,
          selection: TextSelection.collapsed(
            offset: _controller.selection.baseOffset.clamp(0, formatted.length),
          ),
          composing: TextRange.empty,
        );
        _isApplyingHistory = true;
        try {
          _controller.value = nextValue;
          _lastRecordedValue = nextValue;
        } finally {
          _isApplyingHistory = false;
        }
      }
      _toast(AppLocalizations.of(context).editorFormattedWith(_indentSize));
    } catch (_) {
      _toast(AppLocalizations.of(context).editorFixBeforeFormat);
    }
  }

  void _minifyJson() {
    try {
      final parsed = jsonDecode(_controller.text);
      final minified = jsonEncode(parsed);
      if (minified != _controller.text) {
        _pushHistorySnapshot(_controller.value);
        _redoStack.clear();
        _lastEditTime = null;
        _lastEditDelta = 0;
        final nextValue = TextEditingValue(
          text: minified,
          selection: TextSelection.collapsed(
            offset: _controller.selection.baseOffset.clamp(0, minified.length),
          ),
          composing: TextRange.empty,
        );
        _isApplyingHistory = true;
        try {
          _controller.value = nextValue;
          _lastRecordedValue = nextValue;
        } finally {
          _isApplyingHistory = false;
        }
      }
      _toast(AppLocalizations.of(context).editorMinified);
    } catch (_) {
      _toast(AppLocalizations.of(context).editorFixBeforeMinify);
    }
  }

  Future<void> _confirmDeleteFlow() async {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: c.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: c.borderStrong),
        ),
        title: Text(
          l10n.editorDeleteConfirmTitle(_docName),
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: c.ink,
          ),
        ),
        content: Text(
          l10n.editorDeleteConfirmBody,
          style: TextStyle(fontSize: 13.5, color: c.inkMuted),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.commonCancel, style: TextStyle(color: c.inkMuted)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              l10n.commonDelete,
              style: TextStyle(color: c.error, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final docId = widget.document?.id;
    if (docId != null && widget.onDeleteDocument != null) {
      widget.onDeleteDocument!(docId);
    }
    Navigator.pop(context);
  }

  void _handleMenuAction(String action, int byteSize) {
    switch (action) {
      case 'minify':
        _minifyJson();
      case 'copy':
        _copyJson();
      case 'share':
        showShareJsonSheet(
          context,
          fileName: _docName,
          byteSize: byteSize,
          onCopy: _copyJson,
          onShareDest: (dest) =>
              _toast(AppLocalizations.of(context).editorSharedVia(_docName, dest)),
        );
      case 'delete':
        _confirmDeleteFlow();
    }
  }

  PopupMenuItem<String> _menuItem({
    required String value,
    required IconData icon,
    required String label,
    required Color color,
    required Color iconColor,
  }) {
    return PopupMenuItem<String>(
      value: value,
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          Icon(icon, size: 17, color: iconColor),
          const SizedBox(width: 11),
          Text(
            label,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  void _copyJson() {
    Clipboard.setData(ClipboardData(text: _controller.text));
    _toast(AppLocalizations.of(context).editorCopiedJson);
  }

  Future<void> _renameFlow() async {
    final result = await showSaveJsonDialog(
      context,
      initialName: _docName,
      showDestinations: false,
    );
    if (result == null) return;
    setState(() {
      _docName = result.fileName;
    });
    if (!mounted) return;
    _toast(AppLocalizations.of(context).editorRenamedTo(result.fileName));
  }

  Future<void> _saveFlow() async {
    final l10n = AppLocalizations.of(context);
    final result = await showSaveJsonDialog(context, initialName: _docName);
    if (result == null) return;
    final finalName = result.fileName;

    if (result.destination == SaveDestination.device) {
      try {
        final bytes = utf8.encode(_controller.text);
        final outputPath = await FilePicker.platform.saveFile(
          dialogTitle: l10n.sheetSaveJson,
          fileName: finalName,
          type: FileType.custom,
          allowedExtensions: const ['json'],
          bytes: bytes,
        );
        if (!mounted) return;
        if (outputPath == null) {
          return; // User cancelled the native picker
        }
        setState(() {
          _docName = finalName;
          _savedContent = _controller.text;
          _isNewDoc = false;
        });
        _toast(l10n.editorSavedToDevice(finalName));
      } catch (e) {
        if (!mounted) return;
        _toast(l10n.editorFailedSaveDevice(e.toString()));
      }
      return;
    }

    // In-app private persistent storage
    try {
      final docId =
          widget.document?.id ?? 'doc_${DateTime.now().millisecondsSinceEpoch}';
      final dir = await getApplicationDocumentsDirectory();
      final jsonDir = Directory('${dir.path}/json_files');
      if (!await jsonDir.exists()) {
        await jsonDir.create(recursive: true);
      }
      final file = File('${jsonDir.path}/$docId.json');
      await file.writeAsString(_controller.text, flush: true);

      final doc = JsonDocument(
        id: docId,
        name: finalName,
        content: _controller.text,
        updated: 'Edited just now',
        filePath: file.path,
      );
      widget.onSaveDocument(doc);
      if (!mounted) return;
      setState(() {
        _docName = finalName;
        _savedContent = _controller.text;
        _isNewDoc = false;
      });
      _toast(l10n.editorSavedInApp(finalName));
    } catch (e) {
      if (!mounted) return;
      _toast(l10n.editorFailedSave(e.toString()));
    }
  }

  void _validateNow() {
    final l10n = AppLocalizations.of(context);
    final latest = JsonValidationResult.validate(_controller.text, isNewDraft: false);
    setState(() {
      _validation = latest;
      _controller.errorLine = latest.errorLine;
    });
    if (latest.status == ValidationStatus.valid) {
      _toast(l10n.editorValidJson);
    } else if (latest.status == ValidationStatus.draft) {
      _toast(l10n.editorEmpty);
    } else {
      _toast(latest.errorTitle ?? l10n.editorSyntaxError);
    }
  }

  void _toggleIndent() {
    setState(() {
      _indentSize = _indentSize == 2 ? 4 : 2;
    });
    _toast(AppLocalizations.of(context).editorIndentSet(_indentSize));
  }

  void _updateSearchQuery(String query) {
    final matches = JsonSyntaxController.findSearchMatches(_controller.text, query);
    final nextActive = matches.isEmpty ? -1 : 0;
    setState(() {
      _searchQuery = query;
      _searchMatches = matches;
      _activeSearchIndex = nextActive;
    });
    _controller.setSearchState(
      query: query,
      matches: matches,
      activeIndex: nextActive,
    );
    if (nextActive >= 0) {
      _scrollToMatch(nextActive);
    }
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
      _searchMatches = const [];
      _activeSearchIndex = -1;
    });
    _controller.setSearchState(
      query: '',
      matches: const [],
      activeIndex: -1,
    );
  }

  void _navigateSearch(int delta) {
    if (_searchMatches.isEmpty) return;
    final len = _searchMatches.length;
    final next = (_activeSearchIndex + delta + len) % len;
    setState(() => _activeSearchIndex = next);
    _controller.setSearchState(
      query: _searchQuery,
      matches: _searchMatches,
      activeIndex: next,
    );
    _scrollToMatch(next);
  }

  void _scrollToMatch(int index) {
    if (index < 0 || index >= _searchMatches.length) return;
    if (!_editorScrollController.hasClients) return;

    final match = _searchMatches[index];
    final text = _controller.text;
    final safeStart = match.start.clamp(0, text.length);
    final before = text.substring(0, safeStart);
    final lineIndex = '\n'.allMatches(before).length;
    final lastNewline = before.lastIndexOf('\n');
    final colIndex = lastNewline == -1 ? safeStart : safeStart - lastNewline - 1;

    final fontSize = widget.editorSettings.fontSize;
    const lineHeight = 1.6;
    const topPadding = 12.0;
    final lineHeightPx = fontSize * lineHeight;

    final pos = _editorScrollController.position;
    final viewportHeight = pos.viewportDimension;
    final targetY = (topPadding + lineIndex * lineHeightPx - viewportHeight * 0.35)
        .clamp(0.0, pos.maxScrollExtent);

    _editorScrollController.animateTo(
      targetY,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
    );

    if (!widget.editorSettings.wordWrap && _horizontalScrollController.hasClients) {
      final hPos = _horizontalScrollController.position;
      final approxX = colIndex * fontSize * 0.62;
      final targetX = (approxX - hPos.viewportDimension * 0.3)
          .clamp(0.0, hPos.maxScrollExtent);
      _horizontalScrollController.animateTo(
        targetX,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);
    _controller.colors = c;

    final isDirty = _controller.text != _savedContent;
    final byteSize = utf8.encode(_controller.text).length;

    return Scaffold(
      backgroundColor: c.canvas,
      resizeToAvoidBottomInset: false,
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
                    tooltip: l10n.commonBack,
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
                                      ? l10n.editorUnsaved(byteSize)
                                      : (_isNewDoc
                                          ? l10n.editorDraft(byteSize)
                                          : l10n.editorSaved(byteSize)),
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
                    tooltip: l10n.commonSearch,
                    active: _showSearch,
                    onTap: () => setState(() {
                      _showSearch = !_showSearch;
                      if (!_showSearch) {
                        _searchController.clear();
                        _searchQuery = '';
                        _searchMatches = const [];
                        _activeSearchIndex = -1;
                        _controller.setSearchState(
                          query: '',
                          matches: const [],
                          activeIndex: -1,
                        );
                      }
                    }),
                  ),
                  const SizedBox(width: 6),
                  PopupMenuButton<String>(
                    tooltip: l10n.commonMoreOptions,
                    offset: const Offset(0, 36),
                    elevation: 6,
                    shadowColor: Colors.black.withValues(alpha: 0.14),
                    color: c.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(color: c.borderStrong),
                    ),
                    constraints: const BoxConstraints(minWidth: 185, maxWidth: 220),
                    onSelected: (value) => _handleMenuAction(value, byteSize),
                    itemBuilder: (ctx) => [
                      _menuItem(
                        value: 'minify',
                        icon: Icons.compress_rounded,
                        label: l10n.menuMinifyJson,
                        color: c.ink,
                        iconColor: c.accentInk,
                      ),
                      _menuItem(
                        value: 'copy',
                        icon: Icons.copy_outlined,
                        label: l10n.menuCopyJson,
                        color: c.ink,
                        iconColor: c.accentInk,
                      ),
                      _menuItem(
                        value: 'share',
                        icon: Icons.ios_share_rounded,
                        label: l10n.commonShare,
                        color: c.ink,
                        iconColor: c.accentInk,
                      ),
                      _menuItem(
                        value: 'delete',
                        icon: Icons.delete_outline_rounded,
                        label: l10n.commonDelete,
                        color: c.error,
                        iconColor: c.error,
                      ),
                    ],
                    child: IgnorePointer(
                      child: _HeaderBtn(
                        icon: Icons.more_horiz_rounded,
                        tooltip: l10n.commonMoreOptions,
                        onTap: () {},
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
                                controller: _searchController,
                                autofocus: true,
                                textInputAction: TextInputAction.search,
                                onChanged: _updateSearchQuery,
                                onSubmitted: (_) => _navigateSearch(1),
                                style: TextStyle(fontSize: 13, color: c.ink),
                                decoration: InputDecoration(
                                  hintText: l10n.editorFindHint,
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
                                  color: _searchMatches.isEmpty
                                      ? c.error.withValues(alpha: 0.12)
                                      : c.accentSoft,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  _searchMatches.isEmpty
                                      ? 'No results found'
                                      : '${_activeSearchIndex + 1} of ${_searchMatches.length}',
                                  style: AppTheme.mono(
                                    size: 10.5,
                                    color: _searchMatches.isEmpty ? c.error : c.accentInk,
                                  ),
                                ),
                              ),
                              if (_searchMatches.isNotEmpty) ...[
                                const SizedBox(width: 2),
                                Semantics(
                                  button: true,
                                  label: 'Previous match',
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(6),
                                    onTap: () => _navigateSearch(-1),
                                    child: Padding(
                                      padding: const EdgeInsets.all(4),
                                      child: Icon(
                                        Icons.keyboard_arrow_up_rounded,
                                        size: 18,
                                        color: c.ink,
                                      ),
                                    ),
                                  ),
                                ),
                                Semantics(
                                  button: true,
                                  label: 'Next match',
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(6),
                                    onTap: () => _navigateSearch(1),
                                    child: Padding(
                                      padding: const EdgeInsets.all(4),
                                      child: Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        size: 18,
                                        color: c.ink,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                              const SizedBox(width: 2),
                              Semantics(
                                button: true,
                                label: 'Clear search',
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(6),
                                  onTap: _clearSearch,
                                  child: Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: Icon(Icons.close_rounded, size: 16, color: c.inkMuted),
                                  ),
                                ),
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
                            label: l10n.editorCodeTab,
                            active: !_isTreeMode,
                            onTap: () => setState(() => _isTreeMode = false),
                          ),
                          const SizedBox(width: 4),
                          _ModeTab(
                            icon: Icons.account_tree_outlined,
                            label: l10n.editorTreeTab,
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
                                    _isTreeMode
                                        ? l10n.editorStructure
                                        : l10n.editorJsonSource,
                                    style: AppTheme.mono(
                                      size: 10,
                                      weight: FontWeight.w600,
                                      color: c.accentInk,
                                    ),
                                  ),
                                  const Spacer(),
                                  if (_isTreeMode)
                                    Text(
                                      l10n.editorRootKeys,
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
                                          l10n.editorSpacesUpper(_indentSize),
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
                                        ? l10n.editorPath(_selectedPath)
                                        : l10n.editorLineCol(_cursorLine, _cursorCol),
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
                    if (!_isTreeMode &&
                        _validation.status == ValidationStatus.invalid &&
                        _dismissedErrorKey != _errorKeyFor(_validation)) ...[
                      const SizedBox(height: 9),
                      InkWell(
                        onTap: _validation.errorLine != null ? _jumpToError : null,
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
                                            _validation.errorTitle ?? l10n.editorSyntaxError,
                                            style: TextStyle(
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.w600,
                                              color: c.error,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        if (_validation.errorLine != null) ...[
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
                                              _validation.errorCol != null
                                                  ? 'Ln ${_validation.errorLine}:${_validation.errorCol}'
                                                  : 'Ln ${_validation.errorLine}',
                                              style: AppTheme.mono(size: 10, color: c.error),
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                        ],
                                        Semantics(
                                          button: true,
                                          label: 'Dismiss error',
                                          child: InkWell(
                                            borderRadius: BorderRadius.circular(6),
                                            onTap: () => setState(() {
                                              _dismissedErrorKey = _errorKeyFor(_validation);
                                            }),
                                            child: Padding(
                                              padding: const EdgeInsets.all(2),
                                              child: Icon(
                                                Icons.close_rounded,
                                                size: 16,
                                                color: c.error.withValues(alpha: 0.8),
                                              ),
                                            ),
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
                                l10n.editorTreeHint,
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
                    label: l10n.commonUndo,
                    enabled: _history.isNotEmpty,
                    onTap: _undo,
                  ),
                  const SizedBox(width: 6),
                  _ToolBtn(
                    icon: Icons.redo_rounded,
                    label: l10n.commonRedo,
                    enabled: _redoStack.isNotEmpty,
                    onTap: _redo,
                  ),
                  const SizedBox(width: 6),
                  _ToolBtn(
                    icon: Icons.format_align_left_rounded,
                    label: l10n.commonFormat,
                    onTap: _formatJson,
                  ),
                  const SizedBox(width: 6),
                  _ToolBtn(
                    icon: Icons.check_rounded,
                    label: l10n.commonValidate,
                    onTap: _validateNow,
                  ),
                  const SizedBox(width: 6),
                  _ToolBtn(
                    icon: Icons.save_outlined,
                    label: l10n.commonSave,
                    accent: true,
                    onTap: _saveFlow,
                  ),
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
    final wordWrap = widget.editorSettings.wordWrap;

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
        contentPadding: EdgeInsets.fromLTRB(showLineNumbers ? 8 : 12, 12, 14, 16),
        hintText: '{\n  "key": "value"\n}',
        hintStyle: codeStyle.copyWith(color: c.inkDim.withValues(alpha: 0.45)),
      ),
    );

    final editorArea = wordWrap
        ? textField
        : LayoutBuilder(
            builder: (context, constraints) {
              int maxLineLen = 0;
              for (final line in _controller.text.split('\n')) {
                if (line.length > maxLineLen) {
                  maxLineLen = line.length;
                }
              }
              final estimatedWidth = (maxLineLen * fontSize * 0.72) + 48;
              final contentWidth = estimatedWidth > constraints.maxWidth
                  ? estimatedWidth
                  : constraints.maxWidth;
              return SingleChildScrollView(
                controller: _horizontalScrollController,
                scrollDirection: Axis.horizontal,
                child: SizedBox(
                  width: contentWidth,
                  height: constraints.maxHeight,
                  child: textField,
                ),
              );
            },
          );

    if (!showLineNumbers) {
      return editorArea;
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SingleChildScrollView(
          controller: _gutterScrollController,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(12, 12, 0, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(lineCount, (i) {
              final lineNum = i + 1;
              final isError = _validation.errorLine == lineNum;
              final isActive = _cursorLine == lineNum;
              return Text(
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
              );
            }),
          ),
        ),
        Expanded(child: editorArea),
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
            AppLocalizations.of(context).editorTreeSyntaxError,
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
  final bool enabled;
  final VoidCallback onTap;

  const _ToolBtn({
    required this.icon,
    required this.label,
    this.accent = false,
    this.enabled = true,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Expanded(
      child: Opacity(
        opacity: enabled ? 1.0 : 0.42,
        child: InkWell(
          onTap: enabled ? onTap : null,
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
      ),
    );
  }
}
