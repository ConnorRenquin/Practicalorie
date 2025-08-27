import 'package:calorie_app/models/calorie_model.dart';
import 'package:calorie_app/objects/calorie_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FoodWidget extends StatelessWidget {
  const FoodWidget({super.key, required this.calorieItem});

  final CalorieItem calorieItem;

  @override
  Widget build(BuildContext context) {
    final CalorieModel calorieModel = Provider.of<CalorieModel>(context);
    return Card(
      child: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('${calorieItem.name}'),
            Text('${calorieItem.calories} cals.'),
            IconButton(
              onPressed: () {
                calorieModel.removeCalorieItem(calorieItem);
              },
              icon: Icon(Icons.close),
            ),
          ],
        ),
      ),
    );
  }
}
