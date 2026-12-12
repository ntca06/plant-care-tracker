// Started with https://docs.flutter.dev/development/ui/widgets-intro
import 'package:flutter/material.dart';
//import 'package:to_dont_list/objects/item.dart';
import 'package:to_dont_list/widgets/to_do_items.dart';
import 'package:to_dont_list/widgets/to_do_dialog.dart';
import 'package:to_dont_list/objects/plant.dart';
import 'package:to_dont_list/widgets/plant_summary.dart';
import 'package:to_dont_list/theme.dart';

class ToDoList extends StatefulWidget {
  //const ToDoList({super.key});
  const ToDoList({super.key, this.initialPlants});
  final List<Plant>? initialPlants;

  @override
  State createState() => _ToDoListState();
}

class _ToDoListState extends State<ToDoList> {
  //final List<Item> items = [const Item(name: "add more todos")];
  //final _itemSet = <Item>{};
  late final List<Plant> plants;

  //void _handleListChanged(Item item, bool completed) {
    //setState(() {
      // When a user changes what's in the list, you need
      // to change _itemSet inside a setState call to
      // trigger a rebuild.
      // The framework then calls build, below,
      // which updates the visual appearance of the app.

  //     items.remove(item);
  //     if (!completed) {
  //       print("Completing");
  //       _itemSet.add(item);
  //       items.add(item);
  //     } else {
  //       print("Making Undone");
  //       _itemSet.remove(item);
  //       items.insert(0, item);
  //     }
  //   });
  // }
     @override
     void initState() {
      super.initState();
      plants = List.of(widget.initialPlants ??
          [
            Plant(
                name: "Fern",
                wateringIntervalDays: 7,
                lastWatered: DateTime.now())
          ]);
     }

  // void _handleDeleteItem(Item item) {
  //   setState(() {
  //     print("Deleting item");
  //     items.remove(item);
  //   });
  // }

  void _handleWater(Plant plant) {
    setState(() {
      print("Watering plant");
      int index = plants.indexOf(plant);
      if (index != -1) {
        plants[index] = plant.watered(DateTime.now());
      }
    });
  }

  // void _handleNewItem(String itemText, TextEditingController textController) {
  //   setState(() {
  //     print("Adding new item");
  //     Item item = Item(name: itemText);
  //     items.insert(0, item);
  //     textController.clear();
  //   });
  // }

  void _handleWaterAll() {
    setState(() {
      print("Watering all thirsty plants");
      final now = DateTime.now();
      for (int i = 0; i < plants.length; i++) {
        if (plants[i].needsWater(now)) {
          plants[i] = plants[i].watered(now);
        }
      }
    });
  }

  void _handleDeletePlant(Plant plant) {
    setState(() {
      print("Deleting plant");
      plants.remove(plant);
    });
  }

  void _handleNewPlant(
      String plantName, int days, TextEditingController textController) {
    setState(() {
      print("Adding new plant");
      Plant plant = Plant(
          name: plantName,
          wateringIntervalDays: days,
          lastWatered: DateTime.now());
      plants.insert(0, plant);
      textController.clear();
    });
  }


  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final sortedPlants = [...plants]
      ..sort((a, b) => a.daysUntilWater(now).compareTo(b.daysUntilWater(now)));
    final thirstyCount = plants.where((p) => p.needsWater(now)).length;
    return Scaffold(
        appBar: AppBar(
          //title: const Text('To Do List'),
          title: const Text('Plant Care Tracker'),
        ),
        // body: ListView(
        //   padding: const EdgeInsets.symmetric(vertical: 8.0),
        //   children: items.map((item) {
        //     return ToDoListItem(
        //       item: item,
        //       completed: _itemSet.contains(item),
        //       onListChanged: _handleListChanged,
        //       onDeleteItem: _handleDeleteItem,
        //     );
        //   }).toList(),
        body: Column(
          children: [
            PlantSummary(
              total: plants.length,
              thirsty: thirstyCount,
              onWaterAll: _handleWaterAll,
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                children: sortedPlants.map((plant) {
                  return ToDoListItem(
                    plant: plant,
                    now: now,
                    onWater: _handleWater,
                    onDeletePlant: _handleDeletePlant,
                  );
                }).toList(),
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
            child: const Icon(Icons.add),
            onPressed: () {
              showDialog(
                  context: context,
                  builder: (_) {
                    //return ToDoDialog(onListAdded: _handleNewItem);
                    return ToDoDialog(onListAdded: _handleNewPlant);
                  });
            }));
  }
}

void main() {
  runApp(MaterialApp(
    //title: 'To Do List',
    title: 'Plant Care Tracker',
    theme: plantTheme,
    home: ToDoList(),
  ));
}
