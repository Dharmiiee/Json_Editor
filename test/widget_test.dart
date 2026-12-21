import 'package:flutter_test/flutter_test.dart';
import 'package:json_editor/main.dart';

void main() {
  testWidgets('JSON Editor renders Home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const JsonEditorApp());
    expect(find.text('JSON Editor'), findsOneWidget);
    expect(find.text('New file'), findsOneWidget);
  });
}
