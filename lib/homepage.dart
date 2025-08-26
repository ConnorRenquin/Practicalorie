import 'package:calorie_app/services/calorie_model.dart';
import 'package:calorie_app/services/utils.dart';
import 'package:calorie_app/widgets/food_widget.dart';
import 'package:calorie_app/widgets/overview_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20), // Fixed: Use EdgeInsets
      child: const OverviewPage(),
    );
  }
}

class OverviewPage extends StatelessWidget {
  const OverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final calorieModel = Provider.of<CalorieModel>(context);
    List<CalorieItem> todaysItems = calorieModel.calorieDiary;
    return ListView(
      padding: const EdgeInsets.all(5), // Fixed: Use EdgeInsets
      children: [
        OverviewWidget(date: DateHelpers.getCurrentDate()),
        ...todaysItems.map(
          (calorieItem) => FoodWidget(calorieItem: calorieItem),
        ),
      ],
    );
  }
}
