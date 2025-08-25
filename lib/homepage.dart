import 'package:calorie_app/widgets/food_widget.dart';
import 'package:calorie_app/widgets/overview_widget.dart';
import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsetsGeometry.all(20), child: OverviewPage());
  }
}

class OverviewPage extends StatelessWidget {
  const OverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsetsGeometry.all(5),
      children: [
        OverviewWidget(date: DateTime.now(), calorieGoal: 2000),
        FoodWidget(),
        FoodWidget(),
        FoodWidget(),
        FoodWidget(),
        FoodWidget(),
        FoodWidget(),
        FoodWidget(),
        FoodWidget(),
        FoodWidget(),
        FoodWidget(),
        FoodWidget(),
        FoodWidget(),
        FoodWidget(),
      ],
    );
  }
}
