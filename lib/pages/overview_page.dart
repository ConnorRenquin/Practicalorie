import 'package:calorie_app/models/calorie_diary_model.dart';
import 'package:calorie_app/objects/calorie_item.dart';
import 'package:calorie_app/widgets/food_widget.dart';
import 'package:calorie_app/widgets/overview_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OverviewPage extends StatelessWidget {
  const OverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final CalorieDiaryModel calorieModel = Provider.of<CalorieDiaryModel>(
      context,
    );
    List<CalorieItem> todaysItems = calorieModel.calorieDiary;
    return ListView(
      padding: const EdgeInsets.all(5), // Fixed: Use EdgeInsets
      children: [
        OverviewWidget(),
        ...todaysItems.map(
          (calorieItem) => FoodWidget(calorieItem: calorieItem),
        ),
      ],
    );
  }
}
