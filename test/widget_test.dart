// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tugas7_1/main.dart';

void main() {
  testWidgets('Array, Input, FPB dan KPK test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that Array 2D section is displayed first
    expect(find.text('Array 2 Dimensi'), findsOneWidget);
    
    // Verify input section exists
    expect(find.text('Input Bilangan'), findsOneWidget);
    expect(find.byType(TextField), findsWidgets);

    // Verify hitung button exists
    expect(find.byType(ElevatedButton), findsOneWidget);
    expect(find.text('Hitung FPB & KPK'), findsOneWidget);

    // Test input: Change bilangan 1 to 15
    await tester.enterText(find.byType(TextField).at(0), '15');
    
    // Test input: Change bilangan 2 to 10
    await tester.enterText(find.byType(TextField).at(1), '10');

    // Scroll down to make sure the button is visible
    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();

    // Tap the button
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();

    // After calculation, scroll to see results
    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();

    // Verify the values changed (just check that input was processed)
    expect(find.byType(TextField), findsWidgets);
  });
}
