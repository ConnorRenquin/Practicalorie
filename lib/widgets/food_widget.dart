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
        padding: EdgeInsetsGeometry.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              spacing: 10,
              children: [
                Text(
                  '${calorieItem.name}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    height: 2,
                    letterSpacing: 1.5,
                    fontSize: 20,
                  ),
                  textAlign: TextAlign.end,
                ),
                Text(
                  '${calorieItem.calories} cals.',
                  style: TextStyle(fontWeight: FontWeight.w200, fontSize: 15),
                  textAlign: TextAlign.end,
                ),
              ],
            ),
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
