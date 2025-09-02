import 'package:calorie_app/dao/calorie_items_dao.dart';
import 'package:calorie_app/objects/calorie_item.dart';
import 'package:flutter/material.dart';

class CustomCalorieItemsModel extends ChangeNotifier {
  CalorieItemsDAO calorieItemsDAO = CalorieItemsDAO();

  Map<CalorieItemType, List<CalorieItem>> customCalorieItems = {
    CalorieItemType.consumption: [],
    CalorieItemType.expenditure: [],
  };

  Future<void> loadData() async {
    try {
      List<CalorieItem> calorieItems = await calorieItemsDAO
          .getAllCustomCalorieItems();
      customCalorieItems[CalorieItemType.consumption]!.clear();
      customCalorieItems[CalorieItemType.expenditure]!.clear();

      // Sort items by type based on calories
      for (CalorieItem item in calorieItems) {
        if (item.calories < 0) {
          customCalorieItems[CalorieItemType.expenditure]!.add(item);
        } else {
          customCalorieItems[CalorieItemType.consumption]!.add(item);
        }
      }
    } catch (msg) {
      print("An error occured");
      print(msg);
    }
  }

  void addNewCustomCalorieItem(CalorieItem newCalorieItem) {
    if (newCalorieItem.calories < 0) {
      customCalorieItems[CalorieItemType.expenditure]!.add(newCalorieItem);
    } else {
      customCalorieItems[CalorieItemType.consumption]!.add(newCalorieItem);
    }

    calorieItemsDAO.insertCalorieItem(newCalorieItem);

    notifyListeners();
  }

  void removeCustomCalorieItem(
    CalorieItemType calorieItemType,
    CalorieItem calorieItem,
  ) {
    customCalorieItems[calorieItemType]?.remove(calorieItem);
  }
}
