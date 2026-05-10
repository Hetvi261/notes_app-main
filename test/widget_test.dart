import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notes_app/theme/app_theme.dart';
import 'package:notes_app/utils/note_date_formatter.dart';

void main() {
  test('NoteDateFormatter.forCard produces a readable string', () {
    final formatted = NoteDateFormatter.forCard(DateTime(2026, 5, 9, 14, 30));
    expect(formatted, isNotEmpty);
    expect(formatted, contains('2026'));
  });

  testWidgets('buildAppTheme builds a MaterialApp without errors', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: const Scaffold(
          body: Center(child: Text('Notes')),
        ),
      ),
    );
    expect(find.text('Notes'), findsOneWidget);
  });
}
