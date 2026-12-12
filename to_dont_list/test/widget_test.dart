// // This is a basic Flutter widget test.
// //
// // To perform an interaction with a widget in your test, use the WidgetTester
// // utility in the flutter_test package. For example, you can send tap and scroll
// // gestures. You can also use WidgetTester to find child widgets in the widget
// // tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:to_dont_list/main.dart';
import 'package:to_dont_list/objects/plant.dart';
import 'package:to_dont_list/widgets/to_do_items.dart';

// A date n calendar days before today (safe around daylight saving time)
DateTime daysAgo(int days) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day - days);
}

void main() {
  final now = DateTime(2026, 12, 9);

  // Due Dec 8, so on Dec 9 it is overdue by 1 day
  final thirstyPlant = Plant(
      name: "Cactus", wateringIntervalDays: 7, lastWatered: DateTime(2026, 12, 1));
  // Due Dec 15, so on Dec 9 it has 6 days left
  final happyPlant = Plant(
      name: "Fern", wateringIntervalDays: 7, lastWatered: DateTime(2026, 12, 8));

  Widget itemFor(Plant plant) {
    return MaterialApp(
        home: Scaffold(
            body: ToDoListItem(
                plant: plant,
                now: now,
                onWater: (Plant plant) {},
                onDeletePlant: (Plant plant) {})));
  }

  // Yes, you really need the MaterialApp and Scaffold
  testWidgets('ToDoListItem has a name and a status', (tester) async {
    await tester.pumpWidget(itemFor(thirstyPlant));

    expect(find.text('Cactus'), findsOneWidget);
    expect(find.text('Overdue by 1 day'), findsOneWidget);
  });

  testWidgets('ToDoListItem avatar has the abbreviation and status color',
      (tester) async {
    await tester.pumpWidget(itemFor(thirstyPlant));
    CircleAvatar thirsty = tester.firstWidget(find.byType(CircleAvatar));
    expect((thirsty.child as Text).data, "C");
    expect(thirsty.backgroundColor, Colors.orange);

    await tester.pumpWidget(itemFor(happyPlant));
    CircleAvatar happy = tester.firstWidget(find.byType(CircleAvatar));
    expect(happy.backgroundColor, Colors.green);
    expect(find.text('Water in 6 days'), findsOneWidget);
  });

  testWidgets('Default ToDoList has one plant', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ToDoList()));

    expect(find.byType(ToDoListItem), findsOneWidget);
  });

  testWidgets('Clicking and Typing adds plant to ToDoList', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ToDoList()));

    expect(find.byType(TextField), findsNothing);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump(); // Pump after every action to rebuild the widgets
    expect(find.text("Monstera"), findsNothing);

    await tester.enterText(find.byType(TextField), 'Monstera');
    await tester.pump();
    expect(find.text("Monstera"), findsOneWidget);

    await tester.tap(find.byKey(const Key("OKButton")));
    await tester.pump();
    expect(find.text("Monstera"), findsOneWidget);

    expect(find.byType(ToDoListItem), findsNWidgets(2));
  });

  testWidgets('New plant uses the interval picked with the stepper',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ToDoList()));
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();
    expect(find.text("Water every 7 days"), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Moss');
    await tester.pump();
    await tester.tap(find.byKey(const Key("DaysPlusButton")));
    await tester.pump();
    await tester.tap(find.byKey(const Key("DaysPlusButton")));
    await tester.pump();
    expect(find.text("Water every 9 days"), findsOneWidget);

    await tester.tap(find.byKey(const Key("OKButton")));
    await tester.pump();

    expect(find.text("Water in 9 days"), findsOneWidget);
  });

  testWidgets('Dialog stepper stops at 1 day and at 30 days', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ToDoList()));
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();

    for (int i = 0; i < 6; i++) {
      await tester.tap(find.byKey(const Key("DaysMinusButton")));
      await tester.pump();
    }
    expect(find.text("Water every 1 day"), findsOneWidget);
    expect(
        tester
            .widget<IconButton>(find.byKey(const Key("DaysMinusButton")))
            .onPressed,
        isNull);

    for (int i = 0; i < 29; i++) {
      await tester.tap(find.byKey(const Key("DaysPlusButton")));
      await tester.pump();
    }
    expect(find.text("Water every 30 days"), findsOneWidget);
    expect(
        tester
            .widget<IconButton>(find.byKey(const Key("DaysPlusButton")))
            .onPressed,
        isNull);
  });

  testWidgets('OK button is disabled for an empty or blank name',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ToDoList()));
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();

    var ok = tester.widget<ElevatedButton>(find.byKey(const Key("OKButton")));
    expect(ok.onPressed, isNull);

    await tester.enterText(find.byType(TextField), '   ');
    await tester.pump();
    ok = tester.widget<ElevatedButton>(find.byKey(const Key("OKButton")));
    expect(ok.onPressed, isNull);

    await tester.enterText(find.byType(TextField), 'Moss');
    await tester.pump();
    ok = tester.widget<ElevatedButton>(find.byKey(const Key("OKButton")));
    expect(ok.onPressed, isNotNull);
  });

  testWidgets('Cancel closes the dialog without adding a plant',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ToDoList()));
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'Nope');
    await tester.pump();
    await tester.tap(find.byKey(const Key("CancelButton")));
    await tester.pumpAndSettle();

    expect(find.byType(TextField), findsNothing);
    expect(find.text('Nope'), findsNothing);
    expect(find.byType(ToDoListItem), findsOneWidget);
  });

  testWidgets('Tapping a thirsty plant waters it', (tester) async {
    await tester.pumpWidget(MaterialApp(
        home: ToDoList(initialPlants: [
      Plant(name: "Cactus", wateringIntervalDays: 3, lastWatered: daysAgo(5))
    ])));
    expect(find.text("Overdue by 2 days"), findsOneWidget);

    await tester.tap(find.text("Cactus"));
    await tester.pump();

    expect(find.text("Overdue by 2 days"), findsNothing);
    expect(find.text("Water in 3 days"), findsOneWidget);
  });

  testWidgets('Deleting a plant removes it from the list', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ToDoList()));
    expect(find.byType(ToDoListItem), findsOneWidget);

    await tester.tap(find.byKey(const Key("DeleteButton")));
    await tester.pump();

    expect(find.byType(ToDoListItem), findsNothing);
    expect(find.text("No plants yet. Tap + to add one!"), findsOneWidget);
  });

  testWidgets('Thirstiest plants are listed first', (tester) async {
    await tester.pumpWidget(MaterialApp(
        home: ToDoList(initialPlants: [
      Plant(name: "Fern", wateringIntervalDays: 7, lastWatered: daysAgo(0)),
      Plant(name: "Cactus", wateringIntervalDays: 3, lastWatered: daysAgo(5)),
    ])));

    final cactusTop = tester.getTopLeft(find.text("Cactus")).dy;
    final fernTop = tester.getTopLeft(find.text("Fern")).dy;

    expect(cactusTop < fernTop, true);
  });

  testWidgets('Water all waters every thirsty plant', (tester) async {
    await tester.pumpWidget(MaterialApp(
        home: ToDoList(initialPlants: [
      Plant(name: "Cactus", wateringIntervalDays: 3, lastWatered: daysAgo(5)),
      Plant(name: "Basil", wateringIntervalDays: 2, lastWatered: daysAgo(2)),
      Plant(name: "Fern", wateringIntervalDays: 7, lastWatered: daysAgo(0)),
    ])));
    expect(find.text("2 of 3 plants need water"), findsOneWidget);

    await tester.tap(find.byKey(const Key("WaterAllButton")));
    await tester.pump();

    expect(find.text("All plants are happy"), findsOneWidget);
    expect(find.text("Water in 3 days"), findsOneWidget);
    expect(find.text("Water in 2 days"), findsOneWidget);
    expect(find.text("Water in 7 days"), findsOneWidget);
  });
}



// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';

// import 'package:to_dont_list/main.dart';
// import 'package:to_dont_list/objects/item.dart';
// import 'package:to_dont_list/widgets/to_do_items.dart';

// void main() {
//   test('Item abbreviation should be first letter', () {
//     const item = Item(name: "add more todos");
//     expect(item.abbrev(), "a");
//   });

//   // Yes, you really need the MaterialApp and Scaffold
//   testWidgets('ToDoListItem has a text', (tester) async {
//     await tester.pumpWidget(MaterialApp(
//         home: Scaffold(
//             body: ToDoListItem(
//                 item: const Item(name: "test"),
//                 completed: true,
//                 onListChanged: (Item item, bool completed) {},
//                 onDeleteItem: (Item item) {}))));
//     final textFinder = find.text('test');

//     // Use the `findsOneWidget` matcher provided by flutter_test to verify
//     // that the Text widgets appear exactly once in the widget tree.
//     expect(textFinder, findsOneWidget);
//   });

//   testWidgets('ToDoListItem has a Circle Avatar with abbreviation',
//       (tester) async {
//     await tester.pumpWidget(MaterialApp(
//         home: Scaffold(
//             body: ToDoListItem(
//                 item: const Item(name: "test"),
//                 completed: true,
//                 onListChanged: (Item item, bool completed) {},
//                 onDeleteItem: (Item item) {}))));
//     final abbvFinder = find.text('t');
//     final avatarFinder = find.byType(CircleAvatar);

//     CircleAvatar circ = tester.firstWidget(avatarFinder);
//     Text ctext = circ.child as Text;

//     // Use the `findsOneWidget` matcher provided by flutter_test to verify
//     // that the Text widgets appear exactly once in the widget tree.
//     expect(abbvFinder, findsOneWidget);
//     expect(circ.backgroundColor, Colors.black54);
//     expect(ctext.data, "t");
//   });

//   testWidgets('Default ToDoList has one item', (tester) async {
//     await tester.pumpWidget(const MaterialApp(home: ToDoList()));

//     final listItemFinder = find.byType(ToDoListItem);

//     expect(listItemFinder, findsOneWidget);
//   });

//   testWidgets('Clicking and Typing adds item to ToDoList', (tester) async {
//     await tester.pumpWidget(const MaterialApp(home: ToDoList()));

//     expect(find.byType(TextField), findsNothing);

//     await tester.tap(find.byType(FloatingActionButton));
//     await tester.pump(); // Pump after every action to rebuild the widgets
//     expect(find.text("hi"), findsNothing);

//     await tester.enterText(find.byType(TextField), 'hi');
//     await tester.pump();
//     expect(find.text("hi"), findsOneWidget);

//     await tester.tap(find.byKey(const Key("OKButton")));
//     await tester.pump();
//     expect(find.text("hi"), findsOneWidget);

//     final listItemFinder = find.byType(ToDoListItem);

//     expect(listItemFinder, findsNWidgets(2));
//   });

//   // One to test the tap and press actions on the items?
// }
