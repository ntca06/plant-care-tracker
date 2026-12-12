import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:to_dont_list/main.dart';
import 'package:to_dont_list/theme.dart';

void main() {
  test('Theme uses Material 3 and a green color scheme', () {
    expect(plantTheme.useMaterial3, true);
    expect(plantTheme.colorScheme.brightness, Brightness.light);
    expect(plantTheme.colorScheme.primary,
        ColorScheme.fromSeed(seedColor: Colors.green).primary);
  });

  test('Theme sets Nunito as the default font', () {
    expect(plantTheme.textTheme.bodyMedium?.fontFamily, 'Nunito');
  });

  test('App bar title uses Pacifico and is centered', () {
    expect(plantTheme.appBarTheme.titleTextStyle?.fontFamily, 'Pacifico');
    expect(plantTheme.appBarTheme.centerTitle, true);
});

testWidgets('ToDoList picks up the plant theme', (tester) async {
  await tester.pumpWidget(
    MaterialApp(theme: plantTheme, home: const ToDoList()));

  final context = tester.element(find.byType(ToDoList));
  expect(Theme.of(context).colorScheme.primary,
      plantTheme.colorScheme.primary);
  expect(Theme.of(context).textTheme.bodyMedium?.fontFamily, 'Nunito');
});

testWidgets('App bar shows the title', (tester) async {
  await tester.pumpWidget(
    MaterialApp(theme: plantTheme, home: const ToDoList()));

  expect(find.text('Plant Care Tracker'), findsOneWidget);
});

}
