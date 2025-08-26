import 'package:calorie_app/services/utils.dart';
import 'package:flutter/material.dart';

class CalorieItem {
  final int? id;
  final String? name;
  final int? calories;
  CalorieItem({this.id, this.name, this.calories});
}

class CalorieModel extends ChangeNotifier {
  int dailyCalorieGoal = 3240;
  int get caloriesEaten => getCaloriesSum();
  int get remainingCalories => dailyCalorieGoal - caloriesEaten; // Fixed typo
  DateTime selectedDate = DateTime.now();
  Map<DateTime, List<CalorieItem>> calorieDiary = {};

  void addCalorieItem(DateTime? date, CalorieItem calorieItem) {
    // Add food to map if the key exists, if not create the key and add.
    date ??= DateHelpers.getCurrentDate();

    // Fixed: Properly append to existing list or create new one
    if (calorieDiary.containsKey(date)) {
      calorieDiary[date]!.add(calorieItem);
    } else {
      calorieDiary[date] = [calorieItem];
    }

    print("added calorie item");
    notifyListeners();
  }

  void removeCalorieItem(DateTime date, int id) {
    // Remove food from the specified datetime by id.
    if (calorieDiary.containsKey(date)) {
      calorieDiary[date]!.removeWhere((item) => item.id == id);
      // Remove the date entry if no items left
      if (calorieDiary[date]!.isEmpty) {
        calorieDiary.remove(date);
      }
    }
    notifyListeners();
  }

  int getCaloriesSum() {
    int totalCalories = 0; // Fixed typo
    List<CalorieItem>? ateFood = calorieDiary[selectedDate];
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
    // Move the food from one key to another key, making sure that it's
    // removed from the previous entry and added to the new one.
    if (calorieDiary.containsKey(currentDate)) {
      CalorieItem? itemToMove;

      // Find the item to move
      for (CalorieItem item in calorieDiary[currentDate]!) {
        if (item.id == id) {
          itemToMove = item;
          break;
        }
      }

      if (itemToMove != null) {
        // Remove from current date
        calorieDiary[currentDate]!.removeWhere((item) => item.id == id);
        if (calorieDiary[currentDate]!.isEmpty) {
          calorieDiary.remove(currentDate);
        }

        // Add to desired date
        if (calorieDiary.containsKey(desiredDate)) {
          calorieDiary[desiredDate]!.add(itemToMove);
        } else {
          calorieDiary[desiredDate] = [itemToMove];
        }
      }
    }
    notifyListeners();
  }

  void setDailyCalorieGoal(int newDailyCalorieGoal) {
    dailyCalorieGoal = newDailyCalorieGoal;
    notifyListeners();
  }
}
