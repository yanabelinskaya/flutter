import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:notes_flutter/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Notes flow adds and removes a note', (WidgetTester tester) async {
    await tester.pumpWidget(const NotesApp());

    expect(find.text('Заметки'), findsOneWidget);
    expect(find.text('Пока пусто'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Тестовая заметка');
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();

    expect(find.text('Тестовая заметка'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete_outline_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Тестовая заметка'), findsNothing);
  });
}
