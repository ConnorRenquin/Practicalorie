import 'package:calorie_app/database_helper.dart';
import 'package:calorie_app/objects/calorie_item.dart';
import 'package:sqflite/sqflite.dart';

class CalorieItemsDAO {
  DatabaseHelper databaseHelper = DatabaseHelper();

  static final String table = '''
    CREATE TABLE calorie_items (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      calories INTEGER NOT NULL,
      date TEXT NOT NULL,
      created_at TEXT NOT NULL
    )
    ''';

  Future<void> insertCalorieItem(CalorieItem calorieItem) async {
    Database db = await databaseHelper.database;
    Map<String, dynamic> itemMap = {
      'name': calorieItem.name,
      'calories': calorieItem.calories,
      'date':
          calorieItem.date ?? DateTime.now().toIso8601String().substring(0, 10),
      'created_at': DateTime.now().toIso8601String(),
    };
    await db.insert('calorie_items', itemMap);
  }

  Future<List<CalorieItem>> getAllCustomCalorieItems() async {
    try {
      Database db = await databaseHelper.database;
      List<Map<String, dynamic>> items = await db.query(
        'calorie_items',
        orderBy: 'name ASC', // Sort alphabetically
      );

      return items.map((item) => CalorieItem.fromMap(item)).toList();
    } catch (e) {
      print("❌ Error getting all custom calorie items: $e");
      return [];
    }
  }
}
