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

  /// Optional search query to highlight matches.
  String searchQuery = '';

  /// Optional matching bracket character offsets to highlight.
  Set<int> matchingBracketOffsets = const {};

  /// Optional 1-indexed error line to gently tint.
  int? errorLine;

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

    final children = <InlineSpan>[];
    int lastEnd = 0;

    for (final match in _tokenRegex.allMatches(text)) {
      if (match.start > lastEnd) {
        children.add(TextSpan(text: text.substring(lastEnd, match.start), style: baseStyle));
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

      children.add(
        TextSpan(
          text: token,
          style: baseStyle.copyWith(
            color: tokenColor,
            fontWeight: weight,
            backgroundColor: isMatchedBracket
                ? c.accent.withValues(alpha: isDark ? 0.35 : 0.2)
                : null,
          ),
        ),
      );

      lastEnd = match.end;
    }

    if (lastEnd < text.length) {
      children.add(TextSpan(text: text.substring(lastEnd), style: baseStyle));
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
