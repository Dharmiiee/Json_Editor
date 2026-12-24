import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:json_editor/models/json_document.dart';
import 'package:json_editor/screens/home_screen.dart';

Widget _buildHome({
  List<JsonDocument> files = const [],
  ValueChanged<String>? onCreateFile,
  VoidCallback? onOpenBrowse,
}) {
  return MaterialApp(
    home: HomeScreen(
      files: files,
      onCreateFile: onCreateFile ?? (_) {},
      onOpenBrowse: onOpenBrowse ?? () {},
      onOpenSettings: () {},
      onSelectFile: (_) {},
      onOpenExternalFile: (_) {},
    ),
  );
}

void main() {
  testWidgets('HomeScreen displays New File, Recent Files, and Open File', (tester) async {
    await tester.pumpWidget(_buildHome());
    expect(find.text('New File'), findsOneWidget);
    expect(find.text('Recent Files'), findsOneWidget);
    expect(find.text('Open File'), findsOneWidget);
  });

  testWidgets('Create New File dialog prepopulates untitled.json with cursor before .json', (tester) async {
    String? created;
    await tester.pumpWidget(_buildHome(onCreateFile: (name) => created = name));

    await tester.tap(find.text('New File'));
    await tester.pumpAndSettle();

    expect(find.text('Create New File'), findsOneWidget);
    final field = tester.widget<TextField>(find.byType(TextField));
    final controller = field.controller!;
    expect(controller.text, 'untitled.json');
    expect(controller.selection.baseOffset, 'untitled'.length);
    expect(controller.selection.extentOffset, 'untitled'.length);

    await tester.enterText(find.byType(TextField), 'mydata.json');
    await tester.tap(find.text('Create File'));
    await tester.pumpAndSettle();

    expect(created, 'mydata.json');
  });

  testWidgets('Open File dialog shows Open from Device and Open from URL', (tester) async {
    await tester.pumpWidget(_buildHome());

    await tester.tap(find.text('Open File'));
    await tester.pumpAndSettle();

    expect(find.text('Open from Device'), findsOneWidget);
    expect(find.text('Open from URL'), findsOneWidget);
  });
}
