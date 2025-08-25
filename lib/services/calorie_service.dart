typedef FoodItem = (int id, {String name, int calories});

class CalorieService {
  CalorieService._internal();

  Map<DateTime, List<FoodItem>> food = {};

  void addFood(DateTime date, FoodItem foodItem) {
    // Add food to map if the key exists, if not create the key and add.
    food.addAll({
      date: [foodItem],
    });
  }

  void removeFood(DateTime date, int id) {
    // Remove food from the specified datetime by id.
  }

  void clearDay(DateTime date) {
    // remove all entries from a day.
    food.remove(date);
  }

  void moveFood(DateTime currentDate, int id, DateTime desiredTime) {
    // Move the food from one key to another key, making sure that it's
    // removed from the previous entry and added to the new one.
  }
}
