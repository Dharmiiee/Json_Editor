import 'dart:convert';

class JsonDocument {
  static const String helloWorldExample = '''{
  "message": "Hello World!",
  "status": "success",
  "app": "JSON Editor"
}''';

  final String id;
  String name;
  String content;
  String updated;
  String? filePath;

  JsonDocument({
    required this.id,
    required this.name,
    required this.content,
    required this.updated,
    this.filePath,
  });

  int get byteSize => utf8.encode(content).length;

  static List<JsonDocument> sampleFiles() {
    return [
      JsonDocument(
        id: 'app-config',
        name: 'app.config.json',
        updated: 'Edited 2m ago',
        content: const JsonEncoder.withIndent('  ').convert({
          'name': 'Northstar',
          'version': '1.4.0',
          'features': {'offline': true, 'sync': false},
          'cache': {'ttl': 3600, 'units': 'seconds'},
          'tags': ['dev', 'mobile'],
        }),
      ),
      JsonDocument(
        id: 'user-profile',
        name: 'user.profile.json',
        updated: 'Edited yesterday',
        content: const JsonEncoder.withIndent('  ').convert({
          'id': 'usr_9482',
          'handle': 'dharmi',
          'role': 'developer',
          'preferences': {'theme': 'dark', 'notifications': true},
        }),
      ),
      JsonDocument(
        id: 'api-routes',
        name: 'api.routes.json',
        updated: 'Edited 3d ago',
        content: const JsonEncoder.withIndent('  ').convert({
          'baseUrl': 'https://api.example.com/v1',
          'endpoints': ['/health', '/users', '/documents'],
          'timeoutMs': 5000,
        }),
      ),
    ];
  }
}

enum ValidationStatus { valid, invalid, draft }

class JsonValidationResult {
  final ValidationStatus status;
  final String label;
  final int? errorLine;
  final int? errorCol;
  final String? errorTitle;
  final String? errorHint;

  const JsonValidationResult({
    required this.status,
    required this.label,
    this.errorLine,
    this.errorCol,
    this.errorTitle,
    this.errorHint,
  });

  static JsonValidationResult validate(String text, {bool isNewDraft = false}) {
    if (text.trim().isEmpty || (isNewDraft && text.trim() == '{\n  \n}'.trim())) {
      return const JsonValidationResult(
        status: ValidationStatus.draft,
        label: 'Draft',
      );
    }
    try {
      jsonDecode(text);
      return const JsonValidationResult(
        status: ValidationStatus.valid,
        label: 'Valid JSON',
      );
    } on FormatException catch (e) {
      final offset = (e.offset ?? 0).clamp(0, text.length);
      final before = text.substring(0, offset).split('\n');
      final line = before.length;
      final col = before.last.length + 1;

      final friendly = _friendlyError(text, offset, e.message, line, col);
      return JsonValidationResult(
        status: ValidationStatus.invalid,
        label: 'Syntax error',
        errorLine: line,
        errorCol: col,
        errorTitle: friendly.$1,
        errorHint: friendly.$2,
      );
    }
  }

  static (String, String) _friendlyError(
    String text,
    int offset,
    String rawMessage,
    int line,
    int col,
  ) {
    final msg = rawMessage.toLowerCase();

    // Detect trailing comma before } or ]
    if (offset < text.length && (text[offset] == '}' || text[offset] == ']')) {
      final prevNonWs = text.substring(0, offset).trimRight();
      if (prevNonWs.endsWith(',')) {
        return (
          'Trailing comma is not allowed in JSON',
          'Remove the extra comma before "${text[offset]}" near line $line, column $col.',
        );
      }
    }
    if (msg.contains('expected') && msg.contains('property name')) {
      final prevNonWs = text.substring(0, offset).trimRight();
      if (prevNonWs.endsWith(',')) {
        return (
          'Trailing comma is not allowed in JSON',
          'Remove the extra comma before line $line, column $col.',
        );
      }
      return (
        'Expected a property name in double quotes',
        'JSON object keys must be wrapped in double quotes (e.g. "key": value) near line $line, column $col.',
      );
    }
    if (msg.contains('unterminated string')) {
      return (
        'Unterminated string',
        'Add a closing double quote (") for the string near line $line, column $col.',
      );
    }
    if (msg.contains('unexpected end of input')) {
      return (
        'Unexpected end of JSON',
        'Check for a missing closing brace "}" or bracket "]" near line $line, column $col.',
      );
    }
    if (msg.contains('unexpected character') && offset < text.length && text[offset] == "'") {
      return (
        'Single quotes are not allowed in JSON',
        'Use double quotes (") instead of single quotes (\') at line $line, column $col.',
      );
    }

    return (
      rawMessage,
      'Check syntax near line $line, column $col.',
    );
  }
}
