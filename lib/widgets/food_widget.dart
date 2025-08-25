import 'package:flutter/material.dart';

class FoodWidget extends StatelessWidget {
  const FoodWidget({super.key, this.name = "Food", this.calories = 250});

  final String name;
  final int calories;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(name),
            Text('$calories cals.'),
            IconButton(
              onPressed: () {
                print("hello");
              },
              icon: Icon(Icons.close),
            ),
          ],
        ),
      ),
    );
  }
}
