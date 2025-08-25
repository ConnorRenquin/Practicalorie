import 'package:flutter/material.dart';

class OverviewWidget extends StatelessWidget {
  const OverviewWidget({
    super.key,
    required this.date,
    required this.calorieGoal,
  });

  final DateTime date;
  final int calorieGoal;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          spacing: 20,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    print("Decrease Date");
                  },
                  icon: Icon(Icons.arrow_back_sharp),
                ),
                Text('$date'),
                IconButton(
                  onPressed: () {
                    print("Increase Date");
                  },
                  icon: Icon(Icons.arrow_forward_sharp),
                ),
              ],
            ),
            LinearProgressIndicator(value: 0.2),
            Card(
              margin: EdgeInsetsGeometry.all(4),
              color: Colors.blue,
              elevation: 3,
              child: Padding(
                padding: EdgeInsetsGeometry.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text("Goal: $calorieGoal"),
                    Text("Current: $calorieGoal"),
                    Text("Remaining: $calorieGoal"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
