import 'package:flutter/material.dart';

typedef ToDoListAddedCallback = Function(
    //String value, TextEditingController textConroller);
    String value, int days, TextEditingController textConroller);

class ToDoDialog extends StatefulWidget {
  const ToDoDialog({
    super.key,
    required this.onListAdded,
  });

  final ToDoListAddedCallback onListAdded;

  @override
  State<ToDoDialog> createState() => _ToDoDialogState();
}

class _ToDoDialogState extends State<ToDoDialog> {
  // Dialog with text from https://www.appsdeveloperblog.com/alert-dialog-with-a-text-field-in-flutter/
  final TextEditingController _inputController = TextEditingController();
  final ButtonStyle yesStyle = ElevatedButton.styleFrom(
      textStyle: const TextStyle(fontSize: 20), backgroundColor: Colors.green);
  final ButtonStyle noStyle = ElevatedButton.styleFrom(
      textStyle: const TextStyle(fontSize: 20), backgroundColor: Colors.red);

  String valueText = "";
  int days = 7;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      //title: const Text('Item To Add'),
      //content: TextField(
        //onChanged: (value) {
          //setState(() {
            //valueText = value;
          //});
        //},
        //controller: _inputController,
        //decoration: const InputDecoration(hintText: "type something here"),
      title: const Text('Plant to Add'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            onChanged: (value) {
              setState(() {
                valueText = value;
              });
            },
            controller: _inputController,
            decoration: const InputDecoration(hintText: "plant name"),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                key: const Key("DaysMinusButton"),
                icon: const Icon(Icons.remove),
                onPressed: days > 1
                    ? () {
                        setState(() {
                          days--;
                        });
                      }
                    : null,
              ),
              Text("Water every $days ${days == 1 ? 'day' : 'days'}"),
              IconButton(
                key: const Key("DaysPlusButton"),
                icon: const Icon(Icons.add),
                onPressed: days < 30
                    ? () {
                        setState(() {
                          days++;
                        });
                    }
                  : null,
                ),
            ],
          ),
        ],
      ),
      actions: <Widget>[
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _inputController,
          builder: (context, value, child) {
            return ElevatedButton(
              key: const Key("OKButton"),
              style: yesStyle,
              //onPressed: value.text.isNotEmpty
              onPressed: value.text.trim().isNotEmpty
                  ? () {
                      setState(() {
                        //widget.onListAdded(valueText, _inputController);
                        widget.onListAdded(
                            valueText.trim(), days, _inputController);
                        Navigator.pop(context);
                      });
                  }
                : null,
              child: const Text ('OK'),
            );
          },
        ),
        ElevatedButton(
          key: const Key("CancelButton"),
          style: noStyle,
          child: const Text('Cancel'),
          onPressed: () {
            setState(() {
              Navigator.pop(context);
            });
          },
      ),
  ],

    );
  }
}