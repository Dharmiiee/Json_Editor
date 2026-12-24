import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:json_editor/models/json_document.dart';
import 'package:json_editor/screens/editor_screen.dart';
import 'package:json_editor/screens/settings_screen.dart';

Widget _buildEditor({JsonDocument? document}) {
  return MaterialApp(
    home: EditorScreen(
      document: document,
      editorSettings: const EditorSettings(),
      onSaveDocument: (_) {},
    ),
  );
}

void main() {
  group('EditorScreen Undo/Redo', () {
    testWidgets('TEST 1: type {"name":"John"} and press Undo restores previous content', (tester) async {
      final doc = JsonDocument(
        id: 'test-1',
        name: 'test.json',
        content: '',
        updated: 'Just now',
      );
      await tester.pumpWidget(_buildEditor(document: doc));
      await tester.pumpAndSettle();

      final textField = find.byType(TextField);
      expect(textField, findsOneWidget);

      await tester.enterText(textField, '{"name":"John"}');
      await tester.pumpAndSettle();

      final controller = tester.widget<TextField>(textField).controller!;
      expect(controller.text, '{"name":"John"}');

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();

      expect(controller.text, '');
    });

    testWidgets('TEST 2: multiple edits, three Undos, three Redos restore exact content', (tester) async {
      final doc = JsonDocument(
        id: 'test-2',
        name: 'multi.json',
        content: '',
        updated: 'Just now',
      );
      await tester.pumpWidget(_buildEditor(document: doc));
      await tester.pumpAndSettle();

      final textField = find.byType(TextField);
      final controller = tester.widget<TextField>(textField).controller!;

      const step1 = '{\n  "a": 1';
      const step2 = '{\n  "a": 1,\n  "b": 2';
      const step3 = '{\n  "a": 1,\n  "b": 2,\n  "c": 3\n}';

      await tester.enterText(textField, step1);
      await tester.pump(const Duration(milliseconds: 600));
      await tester.enterText(textField, step2);
      await tester.pump(const Duration(milliseconds: 600));
      await tester.enterText(textField, step3);
      await tester.pumpAndSettle();

      expect(controller.text, step3);

      // 3 Undos
      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(controller.text, step2);

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(controller.text, step1);

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(controller.text, '');

      // 3 Redos
      await tester.tap(find.text('Redo'));
      await tester.pumpAndSettle();
      expect(controller.text, step1);

      await tester.tap(find.text('Redo'));
      await tester.pumpAndSettle();
      expect(controller.text, step2);

      await tester.tap(find.text('Redo'));
      await tester.pumpAndSettle();
      expect(controller.text, step3);
    });

    testWidgets('TEST 3: editing after Undo clears Redo stack', (tester) async {
      final doc = JsonDocument(
        id: 'test-3',
        name: 'clear_redo.json',
        content: '',
        updated: 'Just now',
      );
      await tester.pumpWidget(_buildEditor(document: doc));
      await tester.pumpAndSettle();

      final textField = find.byType(TextField);
      final controller = tester.widget<TextField>(textField).controller!;

      await tester.enterText(textField, '{"a":1}');
      await tester.pumpAndSettle();

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(controller.text, '');

      // Enter new text after Undo
      await tester.enterText(textField, '{"b":2}');
      await tester.pumpAndSettle();
      expect(controller.text, '{"b":2}');

      // Tapping Redo should do nothing (Redo stack cleared)
      await tester.tap(find.text('Redo'));
      await tester.pumpAndSettle();
      expect(controller.text, '{"b":2}');
    });

    testWidgets('TEST 4: pasting JSON content and pressing Undo removes pasted content', (tester) async {
      final doc = JsonDocument(
        id: 'test-4',
        name: 'paste.json',
        content: '{"initial":true}',
        updated: 'Just now',
      );
      await tester.pumpWidget(_buildEditor(document: doc));
      await tester.pumpAndSettle();

      final textField = find.byType(TextField);
      final controller = tester.widget<TextField>(textField).controller!;

      const pasted = '{"initial":true,"pasted":[1,2,3]}';
      await tester.enterText(textField, pasted);
      await tester.pumpAndSettle();
      expect(controller.text, pasted);

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(controller.text, '{"initial":true}');
    });
  });
}
