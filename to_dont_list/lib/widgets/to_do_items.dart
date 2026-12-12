import 'package:flutter/material.dart';
import 'package:to_dont_list/objects/plant.dart';

//typedef ToDoListChangedCallback = Function(Item item, bool completed);
//typedef ToDoListRemovedCallback = Function(Item item);
typedef PlantWateredCallback = Function(Plant plant);
typedef PlantRemovedCallback = Function(Plant plant);

class ToDoListItem extends StatelessWidget {
  ToDoListItem(
      //{required this.item,
      //required this.completed,
      //required this.onListChanged,
      //required this.onDeleteItem})
      //: super(key: ObjectKey(item));
      {required this.plant,
      required this.now,
      required this.onWater,
      required this.onDeletePlant})
      : super(key: ObjectKey(plant));

  //final Item item;
  //final bool completed;
  final Plant plant;
  final DateTime now;

  //final ToDoListChangedCallback onListChanged;
  //final ToDoListRemovedCallback onDeleteItem;
  final PlantWateredCallback onWater;
  final PlantRemovedCallback onDeletePlant;

  //Color _getColor(BuildContext context) {
    // The theme depends on the BuildContext because different
    // parts of the tree can have different themes.
    // The BuildContext indicates where the build is
    // taking place and therefore which theme to use.

    //return completed //
        //? Colors.black54
        //: Theme.of(context).primaryColor;
  Color _getColor() {
    return plant.needsWater(now) ? Colors.orange : Colors.green;
  }

  //TextStyle? _getTextStyle(BuildContext context) {
    //if (!completed) return null;
  TextStyle? _getTextStyle() {
    if (!plant.needsWater(now)) return null;
  

    return const TextStyle(
      //color: Colors.black54,
      //decoration: TextDecoration.lineThrough,
      color: Colors.deepOrange,
      fontWeight: FontWeight.bold,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        onWater(plant);
        //onListChanged(item, completed);
      },
      //onLongPress: completed
          //? () {
              //onDeleteItem(item);
            //}
          //: null,
      leading: CircleAvatar(
        //backgroundColor: _getColor(context),
        //child: Text(item.abbrev()),
        backgroundColor: _getColor(),
        child: Text(plant.abbrev()),
      ),
      title: Text(
        //item.name,
        //style: _getTextStyle(context),
        plant.name,
      ),
      subtitle: Text(
        plant.status(now),
        style: _getTextStyle(),
      ),
      trailing: IconButton(
        key: const Key ("DeleteButton"),
        icon: const Icon(Icons.delete),
        onPressed: () {
          onDeletePlant(plant);
        },
      ),
    );
  }
}