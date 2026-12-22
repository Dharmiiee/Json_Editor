import 'package:flutter_test/flutter_test.dart';
import 'package:json_editor/main.dart';
import 'package:json_editor/models/json_document.dart';

void main() {
  testWidgets('JSON Editor renders Home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const JsonEditorApp());
    expect(find.text('JSON Editor'), findsOneWidget);
    expect(find.text('New file'), findsOneWidget);
  });

  group('JsonValidationResult.validate', () {
    test('default Hello World JSON is valid', () {
      final result = JsonValidationResult.validate(
        JsonDocument.helloWorldExample,
        isNewDraft: true,
      );
      expect(result.status, ValidationStatus.valid);
      expect(result.label, 'Valid JSON');
    });

    test('empty or whitespace input is draft, not syntax error', () {
      final emptyResult = JsonValidationResult.validate('');
      expect(emptyResult.status, ValidationStatus.draft);
      expect(emptyResult.label, 'Draft');

      final wsResult = JsonValidationResult.validate('   \n\t  ');
      expect(wsResult.status, ValidationStatus.draft);
      expect(wsResult.label, 'Draft');
    });

    test('invalid JSON returns syntax error with line and column', () {
      final result = JsonValidationResult.validate('{\n  "a": 1,\n}');
      expect(result.status, ValidationStatus.invalid);
      expect(result.label, 'Syntax error');
      expect(result.errorLine, isNotNull);
      expect(result.errorCol, isNotNull);
      expect(result.errorTitle, contains('Trailing comma'));
    });

    test('valid multi-field JSON returns valid', () {
      const sample = '{\n  "message": "Hello, World!",\n  "version": 1,\n  "active": true\n}';
      final result = JsonValidationResult.validate(sample);
      expect(result.status, ValidationStatus.valid);
      expect(result.label, 'Valid JSON');
    });

    test('valid JSON array returns valid', () {
      final result = JsonValidationResult.validate('[1, 2, 3, "hello", true, null]');
      expect(result.status, ValidationStatus.valid);
      expect(result.label, 'Valid JSON');
    });

    test('missing comma returns syntax error with line and column', () {
      const sample = '{\n  "name": "John"\n  "age": 25\n}';
      final result = JsonValidationResult.validate(sample);
      expect(result.status, ValidationStatus.invalid);
      expect(result.errorLine, isNotNull);
      expect(result.errorCol, isNotNull);
    });

    test('incomplete JSON returns unexpected end of input error', () {
      const sample = '{\n  "name": "John"';
      final result = JsonValidationResult.validate(sample);
      expect(result.status, ValidationStatus.invalid);
      expect(result.errorTitle, contains('Unexpected end of JSON'));
      expect(result.errorLine, isNotNull);
      expect(result.errorCol, isNotNull);
    });
  });
}
