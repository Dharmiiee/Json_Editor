import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

/// A [TextEditingController] that applies balanced, readable JSON syntax
/// highlighting without altering cursor offsets or text selection.
class JsonSyntaxController extends TextEditingController {
  JsonSyntaxController({super.text});

  static final RegExp _tokenRegex = RegExp(
    r'"(?:\\.|[^"\\])*"(?=\s*:)' // 1: object key
    r'|"(?:\\.|[^"\\])*"' // 2: string value
    r'|-?\b\d+(?:\.\d+)?(?:[eE][+-]?\d+)?\b' // 3: number
    r'|\b(?:true|false)\b' // 4: boolean
    r'|\bnull\b' // 5: null
    r'|[{}\[\]]' // 6: brackets/braces
    r'|[,:]', // 7: punctuation
  );

  /// Active theme colors, updated before build.
  AppColors? colors;

  /// Optional search query to highlight matches (case-insensitive).
  String searchQuery = '';

  /// Precomputed character ranges matching [searchQuery] in [text].
  List<TextRange> searchMatches = const [];

  /// 0-based index into [searchMatches] for the currently selected match.
  int activeSearchMatchIndex = -1;

  /// Computes case-insensitive match ranges for [query] in [source].
  static List<TextRange> findSearchMatches(String source, String query) {
    if (source.isEmpty || query.isEmpty) return const [];
    final lowerSource = source.toLowerCase();
    final lowerQuery = query.toLowerCase();
    final qLen = lowerQuery.length;
    final matches = <TextRange>[];
    int start = 0;
    while (start <= lowerSource.length - qLen) {
      final idx = lowerSource.indexOf(lowerQuery, start);
      if (idx == -1) break;
      matches.add(TextRange(start: idx, end: idx + qLen));
      start = idx + qLen;
    }
    return matches;
  }

  /// Updates search state and keeps [searchMatches] synchronized.
  void setSearchState({
    required String query,
    required List<TextRange> matches,
    required int activeIndex,
  }) {
    final changed = searchQuery != query ||
        activeSearchMatchIndex != activeIndex ||
        searchMatches.length != matches.length;
    searchQuery = query;
    searchMatches = matches;
    activeSearchMatchIndex = activeIndex;
    if (changed) {
      notifyListeners();
    }
  }

  /// Optional matching bracket character offsets to highlight.
  Set<int> matchingBracketOffsets = const {};

  /// Optional 1-indexed error line to gently tint.
  int? errorLine;

  /// Appends [segment] starting at [globalStart] to [children], splitting it
  /// around any overlapping ranges in [searchMatches].
  void _appendWithSearchHighlights({
    required List<InlineSpan> children,
    required String segment,
    required int globalStart,
    required TextStyle style,
    required Color matchBg,
    required Color matchFg,
    required Color activeMatchBg,
    required Color activeMatchFg,
    required List<TextRange> matches,
    required int activeIndex,
    required List<int> matchCursor,
  }) {
    if (segment.isEmpty) return;
    final globalEnd = globalStart + segment.length;

    if (matches.isEmpty) {
      children.add(TextSpan(text: segment, style: style));
      return;
    }

    int cursor = matchCursor[0];
    while (cursor < matches.length && matches[cursor].end <= globalStart) {
      cursor++;
    }
    matchCursor[0] = cursor;

    if (cursor >= matches.length || matches[cursor].start >= globalEnd) {
      children.add(TextSpan(text: segment, style: style));
      return;
    }

    int pos = globalStart;
    while (cursor < matches.length && matches[cursor].start < globalEnd) {
      final m = matches[cursor];
      final overlapStart = m.start > pos ? m.start : pos;
      final overlapEnd = m.end < globalEnd ? m.end : globalEnd;

      if (overlapStart > pos) {
        children.add(TextSpan(
          text: segment.substring(pos - globalStart, overlapStart - globalStart),
          style: style,
        ));
      }

      if (overlapEnd > overlapStart) {
        final isActive = cursor == activeIndex;
        children.add(TextSpan(
          text: segment.substring(
            overlapStart - globalStart,
            overlapEnd - globalStart,
          ),
          style: style.copyWith(
            color: isActive ? activeMatchFg : matchFg,
            backgroundColor: isActive ? activeMatchBg : matchBg,
            fontWeight: isActive ? FontWeight.w600 : style.fontWeight,
          ),
        ));
      }

      pos = overlapEnd;
      if (m.end <= globalEnd) {
        cursor++;
      } else {
        break;
      }
    }
    matchCursor[0] = cursor;

    if (pos < globalEnd) {
      children.add(TextSpan(
        text: segment.substring(pos - globalStart),
        style: style,
      ));
    }
  }

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final c = colors ?? context.colors;
    final baseStyle = style ?? AppTheme.mono(size: 13.5, color: c.ink, height: 1.55);

    if (text.isEmpty) {
      return TextSpan(text: '', style: baseStyle);
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final keyColor = isDark ? const Color(0xFF9AC5FF) : const Color(0xFF2855B8);
    final stringColor = isDark ? const Color(0xFF7BE3A9) : const Color(0xFF1A7450);
    final numberColor = isDark ? const Color(0xFFF6BE6A) : const Color(0xFFAD5A12);
    final boolColor = isDark ? const Color(0xFFF2A4D8) : const Color(0xFF9F2A6B);
    final nullColor = isDark ? const Color(0xFFFFA585) : const Color(0xFFB84520);
    final bracketColor = isDark ? const Color(0xFFBDB5FF) : const Color(0xFF5B4CD1);
    final punctColor = c.inkMuted;

    final matchBg = isDark
        ? const Color(0xFF1E3A5F)
        : const Color(0xFFD6EBFF);
    final matchFg = isDark
        ? const Color(0xFF9AC5FF)
        : const Color(0xFF174A96);
    final activeMatchBg = isDark
        ? const Color(0xFF2563EB)
        : const Color(0xFF3B82F6);
    const activeMatchFg = Colors.white;

    final matches = searchQuery.isEmpty ? const <TextRange>[] : searchMatches;
    final activeIdx = activeSearchMatchIndex;
    final matchCursor = <int>[0];

    final children = <InlineSpan>[];
    int lastEnd = 0;

    for (final match in _tokenRegex.allMatches(text)) {
      if (match.start > lastEnd) {
        _appendWithSearchHighlights(
          children: children,
          segment: text.substring(lastEnd, match.start),
          globalStart: lastEnd,
          style: baseStyle,
          matchBg: matchBg,
          matchFg: matchFg,
          activeMatchBg: activeMatchBg,
          activeMatchFg: activeMatchFg,
          matches: matches,
          activeIndex: activeIdx,
          matchCursor: matchCursor,
        );
      }

      final token = match.group(0)!;
      Color tokenColor = c.ink;
      FontWeight? weight;

      if (token.startsWith('"')) {
        // Check if followed by colon (ignoring whitespace) -> key
        final after = text.substring(match.end);
        if (RegExp(r'^\s*:').hasMatch(after)) {
          tokenColor = keyColor;
          weight = FontWeight.w500;
        } else {
          tokenColor = stringColor;
        }
      } else if (token == 'true' || token == 'false') {
        tokenColor = boolColor;
        weight = FontWeight.w500;
      } else if (token == 'null') {
        tokenColor = nullColor;
        weight = FontWeight.w500;
      } else if (token == '{' || token == '}' || token == '[' || token == ']') {
        tokenColor = bracketColor;
        weight = FontWeight.w600;
      } else if (token == ',' || token == ':') {
        tokenColor = punctColor;
      } else {
        tokenColor = numberColor;
      }

      final isMatchedBracket =
          token.length == 1 && matchingBracketOffsets.contains(match.start);

      final tokenStyle = baseStyle.copyWith(
        color: tokenColor,
        fontWeight: weight,
        backgroundColor: isMatchedBracket
            ? c.accent.withValues(alpha: isDark ? 0.35 : 0.2)
            : null,
      );

      _appendWithSearchHighlights(
        children: children,
        segment: token,
        globalStart: match.start,
        style: tokenStyle,
        matchBg: matchBg,
        matchFg: matchFg,
        activeMatchBg: activeMatchBg,
        activeMatchFg: activeMatchFg,
        matches: matches,
        activeIndex: activeIdx,
        matchCursor: matchCursor,
      );

      lastEnd = match.end;
    }

    if (lastEnd < text.length) {
      _appendWithSearchHighlights(
        children: children,
        segment: text.substring(lastEnd),
        globalStart: lastEnd,
        style: baseStyle,
        matchBg: matchBg,
        matchFg: matchFg,
        activeMatchBg: activeMatchBg,
        activeMatchFg: activeMatchFg,
        matches: matches,
        activeIndex: activeIdx,
        matchCursor: matchCursor,
      );
    }

    return TextSpan(style: baseStyle, children: children);
  }
}

/// Finds the matching bracket index for the character at or just before [cursor].
Set<int> findMatchingBrackets(String text, int cursor) {
  if (text.isEmpty || cursor < 0) return const {};

  const openers = {'{': '}', '[': ']'};
  const closers = {'}': '{', ']': '['};

  int? idx;
  if (cursor < text.length &&
      (openers.containsKey(text[cursor]) || closers.containsKey(text[cursor]))) {
    idx = cursor;
  } else if (cursor > 0 &&
      (openers.containsKey(text[cursor - 1]) || closers.containsKey(text[cursor - 1]))) {
    idx = cursor - 1;
  }

  if (idx == null) return const {};
  final ch = text[idx];

  if (openers.containsKey(ch)) {
    final target = openers[ch]!;
    int depth = 0;
    bool inStr = false;
    for (int i = idx; i < text.length; i++) {
      final c = text[i];
      if (c == '"' && (i == 0 || text[i - 1] != '\\')) inStr = !inStr;
      if (inStr) continue;
      if (c == ch) depth++;
      if (c == target) {
        depth--;
        if (depth == 0) return {idx, i};
      }
    }
  } else if (closers.containsKey(ch)) {
    final target = closers[ch]!;
    int depth = 0;
    bool inStr = false;
    for (int i = idx; i >= 0; i--) {
      final c = text[i];
      if (c == '"' && (i == 0 || text[i - 1] != '\\')) inStr = !inStr;
      if (inStr) continue;
      if (c == ch) depth++;
      if (c == target) {
        depth--;
        if (depth == 0) return {i, idx};
      }
    }
  }

  return const {};
}
