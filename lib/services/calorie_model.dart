import 'package:calorie_app/services/utils.dart';
import 'package:flutter/material.dart';

class CalorieItem {
  final int? id;
  final String? name;
  final int? calories;
  CalorieItem({this.id, this.name, this.calories});

  @override
  String toString() {
    return "id: $id\nname: $name\ncalories: $calories";
  }
}

class CalorieModel extends ChangeNotifier {
  int dailyCalorieGoal = 3240;
  int get caloriesEaten => getCaloriesSum();
  int get remainingCalories => dailyCalorieGoal - caloriesEaten;
  DateTime selectedDate = DateTime.now();
  List<CalorieItem> calorieDiary = [];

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
      totalCalories += calorieItem.calories ?? 0; // Fixed null safety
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
