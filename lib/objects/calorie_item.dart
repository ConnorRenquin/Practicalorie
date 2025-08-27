class CalorieItem {
  final int? id = 1;
  final String? name;
  final int? calories;
  CalorieItem({this.name = 'Quick', this.calories = 0});

  @override
  String toString() {
    return "id: $id\nname: $name\ncalories: $calories";
  }
}
