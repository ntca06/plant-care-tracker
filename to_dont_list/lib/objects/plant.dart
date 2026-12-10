//data class to keep a plant and its watering schedule

class Plant {
  const Plant({
    required this.name,
    required this.wateringIntervalDays,
    required this.lastWatered,
  }) : assert(name != ""),
       assert(wateringIntervalDays > 0);

  final String name;
  final int wateringIntervalDays;
  final DateTime lastWatered;


  String abbrev() {
    return name.substring(0,1).toUpperCase();
  }

  //calendar days from one date to another but it'll ignore the time of day
  static int _daysBetween(DateTime from, DateTime to) {
    final a = DateTime.utc(from.year, from.month, from.day);
    final b = DateTime.utc(to.year, to.month, to.day);
    return b.difference(a).inDays;
  }

  int daysSinceWatered(DateTime now) {
    return _daysBetween(lastWatered, now);
  }

  int daysUntilWater(DateTime now) {
    return wateringIntervalDays - daysSinceWatered(now);
  }

  bool needsWater(DateTime now) {
    return daysUntilWater(now) <= 0;
  }

  //Plants won't change so watering them gives back a new plant
  Plant watered(DateTime now) {
    return Plant(
      name: name,
      wateringIntervalDays: wateringIntervalDays,
      lastWatered: now);
  }

  String status(DateTime now) {
    int days = daysUntilWater(now);
    if (days < 0) {
      int late = -days;
      return "Overdue by $late ${late == 1 ? 'day' : 'days'}";
    } else if (days == 0) {
      return "Water today!";
    } else {
      return "water in $days ${days == 1 ? 'day' : 'days'}";
    }
  }
}