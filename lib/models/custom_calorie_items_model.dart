import 'package:calorie_app/objects/calorie_item.dart';
import 'package:flutter/material.dart';

class CustomCalorieItemsModel extends ChangeNotifier {
  Map<CalorieItemType, List<CalorieItem>> customCalorieItems = {
    CalorieItemType.consumption: [],
    CalorieItemType.expenditure: [],
  };

  void addNewCustomCalorieItem(CalorieItem newCalorieItem) {
    if (newCalorieItem.calories < 0) {
      customCalorieItems[CalorieItemType.expenditure]!.add(newCalorieItem);
    } else {
      customCalorieItems[CalorieItemType.consumption]!.add(newCalorieItem);
    }
    notifyListeners();
  }

  void removeCustomCalorieItem(
    CalorieItemType calorieItemType,
    CalorieItem calorieItem,
  ) {
    customCalorieItems[calorieItemType]?.remove(calorieItem);
  }
}
