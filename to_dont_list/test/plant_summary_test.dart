import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:to_dont_list/widgets/plant_summary.dart';


Widget wrap(Widget child) {
  return MaterialApp(home: Scaffold(body: child));
}

void main() {
  testWidgets('PlantSummary with no plants invites you to add one',
      (tester) async {
    await tester.pumpWidget(
        wrap(PlantSummary(total: 0, thirsty: 0, onWaterAll: () {})));
        
    expect(find.text("No plants yet. Tap + to add one!"), findsOneWidget);
    final button = tester
        .widget<ElevatedButton>(find.byKey(const Key("WaterAllButton")));
    expect(button.onPressed, isNull);
  });

  testWidgets('PlantSummary says all plants are happy when none are thirsty',
      (tester) async {
    await tester.pumpWidget(
        wrap(PlantSummary(total: 3, thirsty: 0, onWaterAll: () {})));
    expect(find.text("All plants are happy"), findsOneWidget);
    final button = tester
        .widget<ElevatedButton>(find.byKey(const Key("WaterAllButton")));
    expect(button.onPressed, isNull);
  });

  testWidgets('PlantSummary counts thirsty plants with correct wording',
      (tester) async {
    await tester.pumpWidget(
        wrap(PlantSummary(total: 3, thirsty: 2, onWaterAll: () {})));
    expect(find.text("2 of 3 plants need water"), findsOneWidget);
    
    await tester.pumpWidget(
        wrap(PlantSummary(total: 1, thirsty: 1, onWaterAll: () {})));
    expect(find.text("1 of 1 plant needs water"), findsOneWidget);
  });

  testWidgets('PlantSummary counts thirsty plants with correct wording',
      (tester) async {
    await tester.pumpWidget(
        wrap(PlantSummary(total: 3, thirsty: 2, onWaterAll: () {})));
    expect(find.text("2 of 3 plants need water"), findsOneWidget);

    await tester.pumpWidget(
        wrap(PlantSummary(total: 1, thirsty: 1, onWaterAll: () {})));
    expect(find.text("1 of 1 plant needs water"), findsOneWidget);
  });

  testWidgets('Water all button calls onWaterAll when thirsty',
      (tester) async {
    int taps = 0;
    await tester. pumpWidget(wrap(
        PlantSummary(total: 3, thirsty: 2, onWaterAll: () => taps++)));

    await tester.tap(find.byKey(const Key("WaterAllButton")));
    await tester.pump();

    expect(taps, 1);
  });

  test('PlantSummary rejects impossible counts', () {
    expect(() => PlantSummary(total: 1, thirsty: 2, onWaterAll: () {}),
        throwsAssertionError);
    expect(() => PlantSummary(total: 1, thirsty: -1, onWaterAll: () {}), 
        throwsAssertionError);
  });
  
}