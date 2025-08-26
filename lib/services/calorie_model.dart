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
  int get remainingCalories => dailyCalorieGoal - caloriesEaten; // Fixed typo
  DateTime selectedDate = DateTime.now();
  List<CalorieItem> calorieDiary = [];

  void addCalorieItem(DateTime? date, CalorieItem calorieItem) {
    calorieDiary.add(calorieItem);

    print("added calorie item");
    for (CalorieItem calorieItem in calorieDiary) {
      print(calorieItem.toString());
    }
    print(calorieDiary.length);
    notifyListeners();
  }

  void removeCalorieItem(DateTime date, int id) {
    // Remove food from the specified datetime by id.
    notifyListeners();
  }

  int getCaloriesSum() {
    int totalCalories = 0; // Fixed typo
    List<CalorieItem>? ateFood = calorieDiary;
    if (ateFood == null) return 0;

    for (CalorieItem calorieItem in ateFood) {
      totalCalories += calorieItem.calories ?? 0; // Fixed null safety
    }
    return totalCalories;
  }

  void clearDay(DateTime date) {
    // remove all entries from a day.
    calorieDiary.remove(date);
    notifyListeners();
  }

  void moveCalorieItem(DateTime currentDate, int id, DateTime desiredDate) {
    notifyListeners();
  }

  void setDailyCalorieGoal(int newDailyCalorieGoal) {
    dailyCalorieGoal = newDailyCalorieGoal;
    notifyListeners();
  }
}
