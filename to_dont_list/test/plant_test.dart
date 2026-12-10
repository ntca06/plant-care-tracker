import 'package:flutter_test/flutter_test.dart';
import 'package:to_dont_list/objects/plant.dart';

void main() {
  final plant = Plant(
    name: "Fern", wateringIntervalDays: 7, lastWatered: DateTime(2026, 12, 1));

  test('abbrev is the first letter, capitalized', () {
    final lower = Plant(
        name: "aloe", wateringIntervalDays: 7, lastWatered: DateTime(2026, 12, 1));
    expect(plant.abbrev(), "F");
    expect(lower.abbrev(), "A");
  });
  
  test('daysSinceWatered counts calendar days, ignoring the time of day', () {
    final early = Plant(
        name: "Fern",
        wateringIntervalDays: 7,
        lastWatered: DateTime(2026, 12, 1, 0, 1));
    final late = Plant(
        name: "Fern",
        wateringIntervalDays: 7,
        lastWatered: DateTime(2026, 12, 1, 23, 59));

    expect(early.daysSinceWatered(DateTime(2026, 12, 1, 23, 59)), 0);
    expect(late.daysSinceWatered(DateTime(2026, 12, 2, 0, 1)), 1);
  });

  test('daysSinceWatered works across month and year boundaries', () {
    final jan = Plant(
        name: "Fern", wateringIntervalDays: 7, lastWatered: DateTime(2026, 1, 31));
    final dec = Plant(
        name: "Fern", wateringIntervalDays: 7, lastWatered: DateTime(2026, 12, 30));

    expect(jan.daysSinceWatered(DateTime(2026, 2, 2)), 2);
    expect(dec.daysSinceWatered(DateTime(2027, 1, 2)), 3);
  });

  test('daysUntilWater counts down to the due date', () {
    expect(plant.daysUntilWater(DateTime(2026, 12, 1)), 7);
    expect(plant.daysUntilWater(DateTime(2026, 12, 7)), 1);
    expect(plant.daysUntilWater(DateTime(2026, 12, 8)), 0);
    expect(plant.daysUntilWater(DateTime(2026, 12, 12)), -4);
  });

  test('needsWater is false before the due date, true on it and after', () {
    expect(plant.needsWater(DateTime(2026, 12, 7)), false);
    expect(plant.needsWater(DateTime(2026, 12, 8)), true);
    expect(plant.needsWater(DateTime(2026, 12, 20)), true);
  });

  test('status describes upcoming, due and overdue plants', () {
    expect(plant.status(DateTime(2026, 12, 1)), "Water in 7 days");
    expect(plant.status(DateTime(2026, 12, 7)), "Water in 1 day");
    expect(plant.status(DateTime(2026, 12, 8)), "Water today!");
    expect(plant.status(DateTime(2026, 12, 9)), "Overdue by 1 day");
    expect(plant.status(DateTime(2026, 12, 12)), "Overdue by 4 days");
  });

  test('Watered gives a new plant and leaves the original alone',() {
    final today = DateTime(2026, 12, 12);
    final fresh = plant.watered(today);

    expect(fresh.lastWatered, today);
    expect(fresh.name, "Fern");
    expect(fresh.wateringIntervalDays, 7);
    expect(fresh.needsWater(today), false);
    expect(identical(fresh, plant), false);
    expect(plant.lastWatered, DateTime(2026, 12, 1));
  });

  test('Plant rejects an empty name and an intercal of zero or less', () {
    expect(
        () => Plant(
            name: "", wateringIntervalDays: 7, lastWatered: DateTime(2026, 12, 1)),
        throwsAssertionError);
    expect(
        () => Plant(
            name: "Fern", wateringIntervalDays: 0, lastWatered: DateTime(2026, 12, 1)),
        throwsAssertionError);
    expect(
        () => Plant(
            name: "Fern", wateringIntervalDays: -3, lastWatered: DateTime(2026, 12, 1)),
        throwsAssertionError);
  });
}