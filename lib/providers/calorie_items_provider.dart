import 'package:calorie_app/dao/calorie_items_dao.dart';
import 'package:calorie_app/objects/calorie_item.dart';
import 'package:flutter/cupertino.dart';

class CalorieItemsProvider extends ChangeNotifier {
  final CalorieItemsDAO calorieItemsDAO = CalorieItemsDAO();
  List<CalorieItem> calorieItems = [];

  Future<void> loadData() async {
    try {
      List<CalorieItem> newCalorieItems = await calorieItemsDAO
          .getCalorieItems();
      if (!_areListsEqual(calorieItems, newCalorieItems)) {
        calorieItems = newCalorieItems;
        notifyListeners();
      }
    } catch (e) {
      print(e);
    }
  }

  bool _areListsEqual(List<CalorieItem> a, List<CalorieItem> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  Future<void> addCalorieItem(CalorieItem newCalorieItem) async {
    try {
      await calorieItemsDAO.insertCalorieItem(newCalorieItem);
      await loadData();
    } catch (e) {
      print(e);
    }
  }

  Future<void> removeCalorieItem(int id) async {
    try {
      await calorieItemsDAO.removeCalorieItem(id);
      await loadData();
    } catch (e) {
      print(e);
    }
  }

  Future<void> updateCalorieItem(CalorieItem updatedItem) async {
    try {
      await calorieItemsDAO.updateCalorieItem(updatedItem);
      await loadData();
    } catch (e) {
      print(e);
    }
  }
}

