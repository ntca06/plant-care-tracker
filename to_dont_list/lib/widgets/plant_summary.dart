import 'package:flutter/material.dart';

class PlantSummary extends StatelessWidget {
  const PlantSummary({
    super.key,
    required this.total,
    required this.thirsty,
    required this.onWaterAll,
  }) : assert(thirsty >= 0 && thirsty <= total);

  final int total;
  final int thirsty;
  final VoidCallback onWaterAll;

  String _message() {
    if (total == 0) {
      return "No plants yet. Tap + to add one!";
    }
    if (thirsty == 0) {
      return "All plants are happy";
    }
    String noun = total == 1 ? "plant" : "plants";
    String verb = thirsty == 1 ? "needs" : "need";
    return "$thirsty of $total $noun $verb water"; 
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              _message(),
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
            ),
          ),
          ElevatedButton(
            key: const Key("WaterAllButton"),
            onPressed: thirsty > 0 ? onWaterAll : null,
            child: const Text('Water all'),
          ),
        ],
      ),
    );
  }
}