import 'package:calorie_app/services/calorie_model.dart';
import 'package:flutter/material.dart';

class FoodWidget extends StatelessWidget {
  const FoodWidget({super.key, required this.calorieItem});

  final CalorieItem calorieItem;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('${calorieItem.name}'),
            Text('${calorieItem.calories} cals.'),
            IconButton(onPressed: () {}, icon: Icon(Icons.close)),
          ],
        ),
      ),
    );
  }
}
