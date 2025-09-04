import 'package:calorie_app/models/calorie_diary_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OverviewWidget extends StatefulWidget {
  const OverviewWidget({super.key});

  @override
  State<OverviewWidget> createState() => _OverviewWidgetState();
}

class _OverviewWidgetState extends State<OverviewWidget> {
  DateTime selectedDate = DateTime.now();

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final CalorieDiaryModel calorieDiaryModel = Provider.of<CalorieDiaryModel>(
      context,
    );

    double progressBarProgress =
        calorieDiaryModel.caloriesEaten / calorieDiaryModel.dailyCalorieGoal;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      selectedDate = selectedDate.subtract(const Duration(days: 1));
                    });
                  },
                  icon: const Icon(Icons.arrow_back_sharp),
                ),
                InkWell(
                  onTap: () => _pickDate(context),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      '${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      selectedDate = selectedDate.add(const Duration(days: 1));
                    });
                  },
                  icon: const Icon(Icons.arrow_forward_sharp),
                ),
              ],
            ),
            const SizedBox(height: 30),
            LinearProgressIndicator(
              minHeight: 30,
              borderRadius: BorderRadiusDirectional.circular(20),
              value: progressBarProgress,
            ),
            const SizedBox(height: 30),
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(10),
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
