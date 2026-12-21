import 'dart:convert';

class JsonDocument {
  static const String helloWorldExample = '''{
  "message": "Hello, World!",
  "version": 1,
  "active": true
}''';

  final String id;
  String name;
  String content;
  String updated;

  JsonDocument({
    required this.id,
    required this.name,
    required this.content,
    required this.updated,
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
    if (isNewDraft && text.trim() == '{\n  \n}'.trim()) {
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
      return JsonValidationResult(
        status: ValidationStatus.invalid,
        label: 'Syntax error',
        errorLine: line,
        errorCol: col,
        errorTitle: e.message,
        errorHint: 'Check syntax near line $line, column $col.',
      );
    }
  }
}
