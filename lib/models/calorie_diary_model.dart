import 'package:calorie_app/objects/calorie_item.dart';
import 'package:flutter/material.dart';

class CalorieDiaryModel extends ChangeNotifier {
  int dailyCalorieGoal = 3240;
  DateTime selectedDate = DateTime.now();

  List<CalorieItem> calorieDiary = [];

  int get caloriesEaten => getCaloriesSum();
  int get remainingCalories => dailyCalorieGoal - caloriesEaten;

  void addCalorieItem(DateTime? date, CalorieItem calorieItem) {
    calorieDiary.add(calorieItem);
    notifyListeners();
  }

  void removeCalorieItem(CalorieItem calorieItem) {
    // Remove food from the specified datetime by id.
    calorieDiary.remove(calorieItem);
    notifyListeners();
  }

  int getCaloriesSum() {
    int totalCalories = 0; // Fixed typo
    for (CalorieItem calorieItem in calorieDiary) {
      totalCalories += calorieItem.calories;
    }
    return totalCalories;
  }

  void clearDay(DateTime date) {
    // remove all entries from a day.
    notifyListeners();
  }

  void moveCalorieItem(DateTime currentDate, int id, DateTime desiredDate) {
    // move a calorieItem to a different DateTime.
    notifyListeners();
  }

  void setDailyCalorieGoal(int newDailyCalorieGoal) {
    dailyCalorieGoal = newDailyCalorieGoal;
    notifyListeners();
  }
}
