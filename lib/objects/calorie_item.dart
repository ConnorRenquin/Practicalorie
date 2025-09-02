enum Unit { volume, mass }

enum CalorieItemType { consumption, expenditure }

enum MeasurementSystem { metric, imperial }

class CalorieItem {
  int? id; // Database ID
  String name;
  int calories;
  String? date; // Store date as string for database
  String? createdAt;

  CalorieItem({
    this.id,
    required this.name,
    required this.calories,
    this.date,
    this.createdAt,
  });

  // Convert CalorieItem to Map for database storage
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'calories': calories,
      'date': date,
      'created_at': createdAt,
    };
  }

  // Create CalorieItem from database Map
  factory CalorieItem.fromMap(Map<String, dynamic> map) {
    return CalorieItem(
      id: map['id'],
      name: map['name'],
      calories: map['calories'],
      date: map['date'],
      createdAt: map['created_at'],
    );
  }

  @override
  String toString() {
    return 'CalorieItem{id: $id, name: $name, calories: $calories, date: $date}';
  }
}
