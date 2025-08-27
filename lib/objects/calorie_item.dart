enum Unit { volume, mass }

enum CalorieItemType { consumption, expenditure }

enum MeasurementSystem { metric, imperial }

class CalorieItem {
  final int? id = 1;
  final Unit? unit = null;

  final String name;
  final int calories;

  CalorieItem({this.name = "Quick", this.calories = 0});

  @override
  String toString() {
    return "id: $id\nname: $name\ncalories: $calories";
  }
}
