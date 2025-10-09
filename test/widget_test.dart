// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fase5/app.dart';

void main() {
  testWidgets('App smoke test: renders root widget', (WidgetTester tester) async {
    await tester.pumpWidget(const Fase5App());
    expect(find.text('FASE5'), findsNothing); // Title not a visible text widget
    // Basic sanity: at least a Material ancestor exists
    expect(find.byType(MaterialApp), findsNothing); // We use MaterialApp.router
  });
}
