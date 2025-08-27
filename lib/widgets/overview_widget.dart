import 'package:calorie_app/models/calorie_diary_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OverviewWidget extends StatelessWidget {
  const OverviewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    DateTime date = DateTime.now();
    final CalorieDiaryModel calorieDiaryModel = Provider.of<CalorieDiaryModel>(
      context,
    );

    double progressBarProgress =
        calorieDiaryModel.caloriesEaten / calorieDiaryModel.dailyCalorieGoal;

    return Card(
      child: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          spacing: 30,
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
                Text('${date.year}-${date.month}-${date.day}'),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.arrow_forward_sharp),
                ),
              ],
            ),
            LinearProgressIndicator(
              minHeight: 30,
              borderRadius: BorderRadiusDirectional.circular(20),
              value: progressBarProgress,
            ),
            Card(
              elevation: 3,
              child: Padding(
                padding: EdgeInsetsGeometry.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text("Goal: ${calorieDiaryModel.dailyCalorieGoal}"),
                    Text("Remaining: ${calorieDiaryModel.getCaloriesSum()}"),
                    Text("Current: ${calorieDiaryModel.remainingCalories}"),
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
